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

(defclass GeographicMapCellPositionAreaBase (JObject)
  ())

(defvar GeographicMapCellPositionAreaBase.jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE :jnone)
(defun GeographicMapCellPositionAreaBase.jstatic_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE ()
  (when (eq GeographicMapCellPositionAreaBase.jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE :jnone) (setf GeographicMapCellPositionAreaBase.jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE (GeographicMapCellPositionAreaBase.jnew_0)))
  GeographicMapCellPositionAreaBase.jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE)
(defun (setf GeographicMapCellPositionAreaBase.jstatic_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE) (value) (setf GeographicMapCellPositionAreaBase.jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE value))

(defun GeographicMapCellPositionAreaBase.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellPositionAreaBase)))
    (GeographicMapCellPositionAreaBase.jinit_0 this)
    this))

(defun GeographicMapCellPositionAreaBase.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getNextSurroundingGeographicMapCellPosition_0) (defgeneric jm_getNextSurroundingGeographicMapCellPosition_0 (this)))
(defmethod jm_getNextSurroundingGeographicMapCellPosition_0 ((this GeographicMapCellPositionAreaBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getOccupyingGeographicMapCellPositionList_0) (defgeneric jm_getOccupyingGeographicMapCellPositionList_0 (this)))
(defmethod jm_getOccupyingGeographicMapCellPositionList_0 ((this GeographicMapCellPositionAreaBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getSurroundingGeographicMapCellPositionList_0) (defgeneric jm_getSurroundingGeographicMapCellPositionList_0 (this)))
(defmethod jm_getSurroundingGeographicMapCellPositionList_0 ((this GeographicMapCellPositionAreaBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_update_1) (defgeneric jm_update_1 (this p1)))
(defmethod jm_update_1 ((this GeographicMapCellPositionAreaBase) _geographicMapInterface)
  (declare (ignorable this _geographicMapInterface))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "GeographicMapCellPositionAreaBase" "GeographicMapCellPositionAreaInterface")


(JR.classPackage "GeographicMapCellPositionAreaBase" "org.allbinary.game.layer")

