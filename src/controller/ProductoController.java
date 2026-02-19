package controller;

import dao.ProductoDAO;
import model.Producto;
import view.SystemView;
import java.util.List;
import javax.swing.*;
import javax.swing.table.DefaultTableModel;
import java.awt.*;
import java.awt.event.*;

public class ProductoController {

    private ProductoDAO dao = new ProductoDAO();
    private SystemView view;

    public ProductoController(SystemView view) {
        this.view = view;
        
        //cargar todos los datos al iniciar
        iniciarNotas();
        actualizarVentasDia();
        actualizarPanelesInventario();
        listarProductos();
        cargarDestacadosVertical();
        actualizarCardsPedidos();
        listarPedidos();
        listarClientes();
        actualizarResumenClientes();

        //buscador de perfumes
        view.txtBusqueda.addKeyListener(new KeyAdapter() {
            @Override
            public void keyReleased(KeyEvent evt) {
                listarProductos();
            }
        });

        //boton de nuevo pedido
        this.view.btn_nuevo_pedido.addActionListener(e -> {
            String cliente = JOptionPane.showInputDialog("Nombre del Cliente:");
            if (cliente != null) JOptionPane.showMessageDialog(null, "Pedido de " + cliente + " iniciado");
        });

        //click en la tabla para ver detalle
        this.view.tablaPerfumes.addMouseListener(new MouseAdapter() {
            @Override
            public void mouseClicked(MouseEvent e) {
                int fila = view.tablaPerfumes.getSelectedRow();
                if (fila != -1) verDetalle(fila + 1); 
            }
        });
    }

    public void listarProductos() {
        String busqueda = view.txtBusqueda.getText().trim();
        List<Producto> lista;

        if (busqueda.isEmpty() || busqueda.equals("Buscar perfume por nombre...")) {
            lista = dao.listar();
        } else {
            lista = dao.buscar(busqueda);
        }

        DefaultTableModel modelo = (DefaultTableModel) view.tablaPerfumes.getModel();
        DefaultTableModel modeloInv = (DefaultTableModel) view.tablaInventario.getModel();
        modelo.setRowCount(0);
        modeloInv.setRowCount(0);
        
        view.tablaPerfumes.setDefaultRenderer(Object.class, new ImagenTabla());
        view.tablaInventario.setDefaultRenderer(Object.class, new ImagenTabla());
        view.tablaPerfumes.setRowHeight(70);
        view.tablaInventario.setRowHeight(70);

        for (Producto p : lista) {
            JLabel lbl = new JLabel();
            lbl.setHorizontalAlignment(JLabel.CENTER);
            java.net.URL url = getClass().getResource("/imagenes/" + p.getImagen_ruta());
            
            if (url != null) {
                ImageIcon icon = new ImageIcon(new ImageIcon(url).getImage().getScaledInstance(60, 60, Image.SCALE_SMOOTH));
                lbl.setIcon(icon);
            }

            Object[] fila = {lbl, p.getNombre(), p.getNombre_marca(), p.getStock(), p.getPrecioVenta()};
            modelo.addRow(fila);
            modeloInv.addRow(fila);
        }
    }

    private void verDetalle(int id) {
        Object[] datos = dao.buscarDetalleDirecto(id);
        if (datos != null && datos[0] != null) {
            view.lblNombreDetalle.setText(datos[0].toString());
            view.lblMarcaDetalle.setText(datos[1].toString());
            view.lblPrecioDetalle.setText("$ " + datos[2].toString());
            view.txtDescripcionDetalle.setText(datos[3].toString());

            java.net.URL imgURL = getClass().getResource("/imagenes/" + datos[4].toString());
            if (imgURL != null) {
                Image img = new ImageIcon(imgURL).getImage().getScaledInstance(view.lblImagenDetalle.getWidth(),
                        view.lblImagenDetalle.getHeight(), Image.SCALE_SMOOTH);
                view.lblImagenDetalle.setIcon(new ImageIcon(img));
            }
        }
    }

    public void listarPedidos() {
        List<Object[]> lista = dao.listarPedidos();
        DefaultTableModel modelo = (DefaultTableModel) view.tablaPedidos.getModel();
        modelo.setRowCount(0);
        for (Object[] row : lista) {
            modelo.addRow(row);
        }
        if (lista.size() >= 1) view.lblUltimoCliente1.setText("1. " + lista.get(0)[1]);
        if (lista.size() >= 2) view.lblUltimoCliente2.setText("2. " + lista.get(1)[1]);
    }

    public void listarClientes() {
        List<Object[]> lista = dao.listarClientesResumen();
        DefaultTableModel modelo = (DefaultTableModel) view.tablaClientes.getModel();
        modelo.setRowCount(0);
        for (Object[] row : lista) {
            modelo.addRow(row);
        }
    }

    public void iniciarNotas() {
        try {
            view.txtNotas.setText(dao.obtenerNota());
        } catch (Exception e) {}
        view.btnGuardarNotas.addActionListener(e -> {
            if (dao.guardarNota(view.txtNotas.getText())) {
                JOptionPane.showMessageDialog(null, "Nota guardada");
            }
        });
    }

    public void actualizarVentasDia() {
        double[] d = dao.obtenerResumenVentas();
        view.lblCantidadVentas.setText("Ventas: " + (int) d[0]);
        view.lblIngresosDia.setText("Ingresos: $" + d[1]);
    }

    public void actualizarPanelesInventario() {
        double[] d = dao.obtenerTotalesInventario();
        view.lblTotalStock.setText("" + (int) d[0]);
        view.lblBajoStock.setText("" + (int) d[1]);
        view.lblPorVencer.setText("" + (int) d[2]);
    }

    public void cargarDestacadosVertical() {
        List<Producto> lista = dao.obtenerDestacados();
        JLabel[] labels = {view.lblDestacado1, view.lblDestacado2, view.lblDestacado3, view.lblDestacado4};
        for (int i = 0; i < lista.size() && i < labels.length; i++) {
            java.net.URL url = getClass().getResource("/imagenes/" + lista.get(i).getImagen_ruta());
            if (url != null) {
                labels[i].setIcon(new ImageIcon(new ImageIcon(url).getImage().getScaledInstance(50, 50, Image.SCALE_SMOOTH)));
                labels[i].setText("<html>" + lista.get(i).getNombre() + "</html>");
            }
        }
    }

    public void actualizarCardsPedidos() {
        int[] d = dao.obtenerResumenPedidos();
        view.lblPedidosDia.setText("" + d[0]);
        view.lblPedidosPendientes.setText("" + d[1]);
        view.lblPedidosCompletados.setText("" + d[2]);
    }

    public void actualizarResumenClientes() {
        int[] r = dao.obtenerResumenClientes();
        view.lblTotalRegistrados.setText("" + r[0]);
        view.lblTotalFrecuentes.setText("" + r[1]);
    }
}

