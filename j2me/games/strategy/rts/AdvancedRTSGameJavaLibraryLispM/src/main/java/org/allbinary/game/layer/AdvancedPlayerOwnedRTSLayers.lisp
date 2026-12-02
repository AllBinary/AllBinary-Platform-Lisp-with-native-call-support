;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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

(defclass AdvancedPlayerOwnedRTSLayers (PlayerOwnedRTSLayers)
  ((f_unitsList :initform nil)
   (f_waypointsList :initform nil)
   (f_buildingList :initform nil)
   (f_baseList :initform nil)
   (f_garrisonList :initform nil)
   (f_houseList :initform nil)
   (f_labList :initform nil)
   (f_factoryList :initform nil)))

(defun AdvancedPlayerOwnedRTSLayers.jnew_0 ()
  (let ((this (make-instance 'AdvancedPlayerOwnedRTSLayers)))
    (AdvancedPlayerOwnedRTSLayers.jinit_0 this)
    this))

(defun AdvancedPlayerOwnedRTSLayers.jinit_0 (this)
  (JR.superInit "PlayerOwnedRTSLayers" 0 this)
    (setf (slot-value this 'f_unitsList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_waypointsList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_buildingList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_baseList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_garrisonList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_houseList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_labList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_factoryList) (BasicArrayListD.jnew_0))
  this)

    
(unless (fboundp 'jm_addUnit_1) (defgeneric jm_addUnit_1 (this p1)))
(defmethod jm_addUnit_1 ((this AdvancedPlayerOwnedRTSLayers) _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let ()
    (block jreturn
        (jm_add_1 (slot-value this 'f_unitsList) _rtsLayer)
        (jm_add_1 (slot-value this 'f_rtsLayerList) _rtsLayer))))

    
(unless (fboundp 'jm_addWaypoint_1) (defgeneric jm_addWaypoint_1 (this p1)))
(defmethod jm_addWaypoint_1 ((this AdvancedPlayerOwnedRTSLayers) _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let ()
    (block jreturn
        (jm_add_1 (slot-value this 'f_waypointsList) _rtsLayer)
        (jm_add_1 (slot-value this 'f_rtsLayerList) _rtsLayer))))

    
(unless (fboundp 'jm_addBase_1) (defgeneric jm_addBase_1 (this p1)))
(defmethod jm_addBase_1 ((this AdvancedPlayerOwnedRTSLayers) _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let ()
    (block jreturn
        (jm_add_1 (slot-value this 'f_baseList) _rtsLayer)
        (jm_add_1 (slot-value this 'f_buildingList) _rtsLayer)
        (jm_add_1 (slot-value this 'f_rtsLayerList) _rtsLayer))))

    
(unless (fboundp 'jm_addGarrison_1) (defgeneric jm_addGarrison_1 (this p1)))
(defmethod jm_addGarrison_1 ((this AdvancedPlayerOwnedRTSLayers) _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let ()
    (block jreturn
        (jm_add_1 (slot-value this 'f_garrisonList) _rtsLayer)
        (jm_add_1 (slot-value this 'f_buildingList) _rtsLayer)
        (jm_add_1 (slot-value this 'f_rtsLayerList) _rtsLayer))))

    
(unless (fboundp 'jm_addHouse_1) (defgeneric jm_addHouse_1 (this p1)))
(defmethod jm_addHouse_1 ((this AdvancedPlayerOwnedRTSLayers) _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let ()
    (block jreturn
        (jm_add_1 (slot-value this 'f_houseList) _rtsLayer)
        (jm_add_1 (slot-value this 'f_buildingList) _rtsLayer)
        (jm_add_1 (slot-value this 'f_rtsLayerList) _rtsLayer))))

    
(unless (fboundp 'jm_addLab_1) (defgeneric jm_addLab_1 (this p1)))
(defmethod jm_addLab_1 ((this AdvancedPlayerOwnedRTSLayers) _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let ()
    (block jreturn
        (jm_add_1 (slot-value this 'f_labList) _rtsLayer)
        (jm_add_1 (slot-value this 'f_buildingList) _rtsLayer)
        (jm_add_1 (slot-value this 'f_rtsLayerList) _rtsLayer))))

    
(unless (fboundp 'jm_addFactory_1) (defgeneric jm_addFactory_1 (this p1)))
(defmethod jm_addFactory_1 ((this AdvancedPlayerOwnedRTSLayers) _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let ()
    (block jreturn
        (jm_add_1 (slot-value this 'f_factoryList) _rtsLayer)
        (jm_add_1 (slot-value this 'f_buildingList) _rtsLayer)
        (jm_add_1 (slot-value this 'f_rtsLayerList) _rtsLayer))))

    
(unless (fboundp 'jm_removeUnit_1) (defgeneric jm_removeUnit_1 (this p1)))
(defmethod jm_removeUnit_1 ((this AdvancedPlayerOwnedRTSLayers) _gameLayer)
  (declare (ignorable this _gameLayer))
  (let ()
    (block jreturn
        (jm_remove_1 (slot-value this 'f_unitsList) _gameLayer)
        (jm_remove_1 (slot-value this 'f_rtsLayerList) _gameLayer))))

    
(unless (fboundp 'jm_removeWaypoint_1) (defgeneric jm_removeWaypoint_1 (this p1)))
(defmethod jm_removeWaypoint_1 ((this AdvancedPlayerOwnedRTSLayers) _gameLayer)
  (declare (ignorable this _gameLayer))
  (let ()
    (block jreturn
        (jm_remove_1 (slot-value this 'f_waypointsList) _gameLayer)
        (jm_remove_1 (slot-value this 'f_rtsLayerList) _gameLayer))))

    
(unless (fboundp 'jm_getUnitsList_0) (defgeneric jm_getUnitsList_0 (this)))
(defmethod jm_getUnitsList_0 ((this AdvancedPlayerOwnedRTSLayers))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_unitsList)))))

    
(unless (fboundp 'jm_getWaypointsList_0) (defgeneric jm_getWaypointsList_0 (this)))
(defmethod jm_getWaypointsList_0 ((this AdvancedPlayerOwnedRTSLayers))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_waypointsList)))))

    
(unless (fboundp 'jm_getBaseList_0) (defgeneric jm_getBaseList_0 (this)))
(defmethod jm_getBaseList_0 ((this AdvancedPlayerOwnedRTSLayers))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_baseList)))))

    
(unless (fboundp 'jm_getGarrisonList_0) (defgeneric jm_getGarrisonList_0 (this)))
(defmethod jm_getGarrisonList_0 ((this AdvancedPlayerOwnedRTSLayers))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_garrisonList)))))

    
(unless (fboundp 'jm_getHouseList_0) (defgeneric jm_getHouseList_0 (this)))
(defmethod jm_getHouseList_0 ((this AdvancedPlayerOwnedRTSLayers))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_houseList)))))

    
(unless (fboundp 'jm_getLabList_0) (defgeneric jm_getLabList_0 (this)))
(defmethod jm_getLabList_0 ((this AdvancedPlayerOwnedRTSLayers))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_labList)))))

    
(unless (fboundp 'jm_getFactoryList_0) (defgeneric jm_getFactoryList_0 (this)))
(defmethod jm_getFactoryList_0 ((this AdvancedPlayerOwnedRTSLayers))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_factoryList)))))

    
(unless (fboundp 'jm_getTotalBuildings_0) (defgeneric jm_getTotalBuildings_0 (this)))
(defmethod jm_getTotalBuildings_0 ((this AdvancedPlayerOwnedRTSLayers))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ (jm_size_0 (slot-value this 'f_baseList)) (jm_size_0 (slot-value this 'f_garrisonList)))) (jm_size_0 (slot-value this 'f_houseList)))) (jm_size_0 (slot-value this 'f_labList)))) (jm_size_0 (slot-value this 'f_factoryList))))))))

    
(unless (fboundp 'jm_removeBuilding_1) (defgeneric jm_removeBuilding_1 (this p1)))
(defmethod jm_removeBuilding_1 ((this AdvancedPlayerOwnedRTSLayers) _layerInterface)
  (declare (ignorable this _layerInterface))
  (let ()
    (block jreturn
        (jm_add_1 (slot-value this 'f_buildingList) _layerInterface)
        (if (jm_remove_1 (jm_getBaseList_0 this) _layerInterface)
            (progn
            (jm_remove_1 (slot-value this 'f_rtsLayerList) _layerInterface))
            (if (jm_remove_1 (jm_getFactoryList_0 this) _layerInterface)
            (progn
            (jm_remove_1 (slot-value this 'f_rtsLayerList) _layerInterface))
            (if (jm_remove_1 (jm_getGarrisonList_0 this) _layerInterface)
            (progn
            (jm_remove_1 (slot-value this 'f_rtsLayerList) _layerInterface))
            (if (jm_remove_1 (jm_getLabList_0 this) _layerInterface)
            (progn
            (jm_remove_1 (slot-value this 'f_rtsLayerList) _layerInterface))
            (if (jm_remove_1 (jm_getHouseList_0 this) _layerInterface)
            (progn
            (jm_remove_1 (slot-value this 'f_rtsLayerList) _layerInterface))))))))))

    
(unless (fboundp 'jm_toString_0) (defgeneric jm_toString_0 (this)))
(defmethod jm_toString_0 ((this AdvancedPlayerOwnedRTSLayers))
  (declare (ignorable this))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (call-next-method this))
        (jm_append_1 _stringBuffer " Bases: ")
        (jm_appendint_1 _stringBuffer (jm_size_0 (jm_getBaseList_0 this)))
        (jm_append_1 _stringBuffer " Factory: ")
        (jm_appendint_1 _stringBuffer (jm_size_0 (jm_getFactoryList_0 this)))
        (jm_append_1 _stringBuffer " Garrison: ")
        (jm_appendint_1 _stringBuffer (jm_size_0 (jm_getGarrisonList_0 this)))
        (jm_append_1 _stringBuffer " Labs: ")
        (jm_appendint_1 _stringBuffer (jm_size_0 (jm_getLabList_0 this)))
        (jm_append_1 _stringBuffer " Houses: ")
        (jm_appendint_1 _stringBuffer (jm_size_0 (jm_getHouseList_0 this)))
        (jm_append_1 _stringBuffer " Waypoints: ")
        (jm_appendint_1 _stringBuffer (jm_size_0 (jm_getWaypointsList_0 this)))
        (jm_append_1 _stringBuffer " Units: ")
        (jm_appendint_1 _stringBuffer (jm_size_0 (jm_getUnitsList_0 this)))
        (return-from jreturn (jm_toString_0 _stringBuffer)))))

    
(unless (fboundp 'jm_getBuildingList_0) (defgeneric jm_getBuildingList_0 (this)))
(defmethod jm_getBuildingList_0 ((this AdvancedPlayerOwnedRTSLayers))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_buildingList)))))
(JR.inheritStatics "AdvancedPlayerOwnedRTSLayers" "PlayerOwnedRTSLayers")


(JR.classPackage "AdvancedPlayerOwnedRTSLayers" "org.allbinary.game.layer")

