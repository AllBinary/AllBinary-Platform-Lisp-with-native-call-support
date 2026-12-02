;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot 
;;;;   
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.behavior.topview

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass TopViewCharacterInterface (JObject)
  ())

(defun TopViewCharacterInterface.jnew_0 ()
  (let ((this (make-instance 'TopViewCharacterInterface)))
    (TopViewCharacterInterface.jinit_0 this)
    this))

(defun TopViewCharacterInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_terrainMove_4) (defgeneric jm_terrainMove_4 (this p1 p2 p3 p4)))
(defmethod jm_terrainMove_4 ((this TopViewCharacterInterface) _geographicMapInterfaceArray _geographicMapCellTypeArray _x _y)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray _x _y))
  (error (JR.newException "AbstractMethodError" "terrainMove")))

    
(unless (fboundp 'jm_terrainEvent_5) (defgeneric jm_terrainEvent_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_terrainEvent_5 ((this TopViewCharacterInterface) _x _y _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition)
  (declare (ignorable this _x _y _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition))
  (error (JR.newException "AbstractMethodError" "terrainEvent")))

    
(unless (fboundp 'jm_move_0) (defgeneric jm_move_0 (this)))
(defmethod jm_move_0 ((this TopViewCharacterInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "move")))

    
(unless (fboundp 'jm_upp_0) (defgeneric jm_upp_0 (this)))
(defmethod jm_upp_0 ((this TopViewCharacterInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "upp")))

    
(unless (fboundp 'jm_leftp_0) (defgeneric jm_leftp_0 (this)))
(defmethod jm_leftp_0 ((this TopViewCharacterInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "leftp")))

    
(unless (fboundp 'jm_rightp_0) (defgeneric jm_rightp_0 (this)))
(defmethod jm_rightp_0 ((this TopViewCharacterInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "rightp")))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this TopViewCharacterInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "reset")))


(JR.classPackage "TopViewCharacterInterface" "org.allbinary.game.behavior.topview")

