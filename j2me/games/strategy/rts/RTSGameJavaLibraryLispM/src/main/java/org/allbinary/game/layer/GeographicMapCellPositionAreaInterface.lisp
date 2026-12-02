;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GeographicMapCellPositionAreaInterface (JObject)
  ())

(defun GeographicMapCellPositionAreaInterface.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellPositionAreaInterface)))
    (GeographicMapCellPositionAreaInterface.jinit_0 this)
    this))

(defun GeographicMapCellPositionAreaInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getNextSurroundingGeographicMapCellPosition_0) (defgeneric jm_getNextSurroundingGeographicMapCellPosition_0 (this)))
(defmethod jm_getNextSurroundingGeographicMapCellPosition_0 ((this GeographicMapCellPositionAreaInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getNextSurroundingGeographicMapCellPosition")))

    
(unless (fboundp 'jm_getOccupyingGeographicMapCellPositionList_0) (defgeneric jm_getOccupyingGeographicMapCellPositionList_0 (this)))
(defmethod jm_getOccupyingGeographicMapCellPositionList_0 ((this GeographicMapCellPositionAreaInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getOccupyingGeographicMapCellPositionList")))

    
(unless (fboundp 'jm_getSurroundingGeographicMapCellPositionList_0) (defgeneric jm_getSurroundingGeographicMapCellPositionList_0 (this)))
(defmethod jm_getSurroundingGeographicMapCellPositionList_0 ((this GeographicMapCellPositionAreaInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getSurroundingGeographicMapCellPositionList")))

    
(unless (fboundp 'jm_update_1) (defgeneric jm_update_1 (this p1)))
(defmethod jm_update_1 ((this GeographicMapCellPositionAreaInterface) _geographicMapInterface)
  (declare (ignorable this _geographicMapInterface))
  (error (JR.newException "AbstractMethodError" "update")))


(JR.classPackage "GeographicMapCellPositionAreaInterface" "org.allbinary.game.layer")

