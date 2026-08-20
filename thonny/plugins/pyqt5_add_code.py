import os
from datetime import date
from thonny import get_workbench
from thonny.languages import tr
from thonny.ui_utils import select_sequence

def add_pyqt_code():
    
     get_workbench().get_editor_notebook().get_current_editor().get_code_view().text.insert('0.0',
	 '''from PyQt5.uic import loadUi
from PyQt5.QtWidgets import QApplication
#-------------------------------------------


  
#-------------------------------------------
app = QApplication([])
windows = loadUi ("Nom_Interface.ui") #changer Nom_Interface
windows.show()
windows.Nom_Bouton.clicked.connect(Nom_Module) #changer Nom_Bouton et Nom_Module
app.exec_()'''
)

def load_plugin():
    
    get_workbench().add_command(
        "ahmedev_command",
        "tools",
        tr("Ajouter le code PyQt"),
        add_pyqt_code,
		default_sequence=select_sequence("<Control-Shift-B>", "<Command-Shift-B>"),
    )