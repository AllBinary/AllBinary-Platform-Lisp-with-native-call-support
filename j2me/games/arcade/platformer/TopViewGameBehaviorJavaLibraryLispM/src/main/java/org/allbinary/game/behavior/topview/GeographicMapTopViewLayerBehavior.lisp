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

(defclass GeographicMapTopViewLayerBehavior (TopViewGameLayerBehavior)
  ())

    
(defun GeographicMapTopViewLayerBehavior.jnew_1 (_maxGravityActionIndex)
  (declare (ignorable _maxGravityActionIndex))
  (let ((this (make-instance 'GeographicMapTopViewLayerBehavior)))
    (GeographicMapTopViewLayerBehavior.jinit_1 this _maxGravityActionIndex)
    this))

(defun GeographicMapTopViewLayerBehavior.jinit_1 (this _maxGravityActionIndex)
  (declare (ignorable this _maxGravityActionIndex))
  (let ()
    (block jreturn
        (progn (JR.superInit "TopViewGameLayerBehavior" 1 this _maxGravityActionIndex) nil)))
  this)

    
(unless (fboundp 'jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6) (defgeneric jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 ((this GeographicMapTopViewLayerBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y))
  (let ()
    (block jreturn
        (return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))

    
(unless (fboundp 'jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5) (defgeneric jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 ((this GeographicMapTopViewLayerBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer))
  (let ()
    (block jreturn
        (return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))

    
(unless (fboundp 'jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5) (defgeneric jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 ((this GeographicMapTopViewLayerBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPositionList _velocityProperties _layer)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPositionList _velocityProperties _layer))
  (let ()
    (block jreturn
        (return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))

    
(unless (fboundp 'jm_gravity_4) (defgeneric jm_gravity_4 (this p1 p2 p3 p4)))
(defmethod jm_gravity_4 ((this GeographicMapTopViewLayerBehavior) _velocityProperties _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition)
  (declare (ignorable this _velocityProperties _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_left_4) (defgeneric jm_left_4 (this p1 p2 p3 p4)))
(defmethod jm_left_4 ((this GeographicMapTopViewLayerBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_move_6) (defgeneric jm_move_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_move_6 ((this GeographicMapTopViewLayerBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_moveAndLand_7) (defgeneric jm_moveAndLand_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_moveAndLand_7 ((this GeographicMapTopViewLayerBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer _x _y)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer _x _y))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_right_4) (defgeneric jm_right_4 (this p1 p2 p3 p4)))
(defmethod jm_right_4 ((this GeographicMapTopViewLayerBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_hasSolidBlock_2) (defgeneric jm_hasSolidBlock_2 (this p1 p2)))
(defmethod jm_hasSolidBlock_2 ((this GeographicMapTopViewLayerBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray))
  (let (_size _basicTopViewGeographicMapCellTypeFactory _index)
  (declare (ignorable _size _basicTopViewGeographicMapCellTypeFactory _index))
    (block jreturn
        (setf _size (length _geographicMapInterfaceArray))
        (setf _basicTopViewGeographicMapCellTypeFactory nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _basicTopViewGeographicMapCellTypeFactory (jm_getGeographicMapCellTypeFactory_0 (aref _geographicMapInterfaceArray _index)))
            (if (jm_isType_1 (slot-value _basicTopViewGeographicMapCellTypeFactory 'f_BLOCK_CELL_TYPE) (aref _geographicMapCellTypeArray _index))
                (progn
                (return-from jreturn t))))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_isOffMap_2) (defgeneric jm_isOffMap_2 (this p1 p2)))
(defmethod jm_isOffMap_2 ((this GeographicMapTopViewLayerBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray))
  (let (_size _basicTopViewGeographicMapCellTypeFactory _index)
  (declare (ignorable _size _basicTopViewGeographicMapCellTypeFactory _index))
    (block jreturn
        (setf _size (length _geographicMapInterfaceArray))
        (setf _basicTopViewGeographicMapCellTypeFactory nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _basicTopViewGeographicMapCellTypeFactory (jm_getGeographicMapCellTypeFactory_0 (aref _geographicMapInterfaceArray _index)))
            (if (jm_isType_1 (slot-value _basicTopViewGeographicMapCellTypeFactory 'f_OFF_MAP_CELL_TYPE) (aref _geographicMapCellTypeArray _index))
                (progn
                (return-from jreturn t))))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn nil))))
(JR.inheritStatics "GeographicMapTopViewLayerBehavior" "TopViewGameLayerBehavior")


(JR.classPackage "GeographicMapTopViewLayerBehavior" "org.allbinary.game.behavior.topview")

