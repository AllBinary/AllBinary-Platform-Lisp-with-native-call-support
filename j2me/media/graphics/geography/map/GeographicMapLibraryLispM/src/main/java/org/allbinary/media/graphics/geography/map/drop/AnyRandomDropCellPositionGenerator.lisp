;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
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
;;;; package org.allbinary.media.graphics.geography.map.drop

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass AnyRandomDropCellPositionGenerator (BaseDropCellPositionGenerator)
  ((f_list :initform nil)
   (f_geographicMapInterface :initform nil)))

(defun AnyRandomDropCellPositionGenerator.jnew_0 ()
  (let ((this (make-instance 'AnyRandomDropCellPositionGenerator)))
    (AnyRandomDropCellPositionGenerator.jinit_0 this)
    this))

(defun AnyRandomDropCellPositionGenerator.jinit_0 (this)
  (JR.superInit "BaseDropCellPositionGenerator" 0 this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_geographicMapInterface) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
  this)

    
(unless (fboundp 'jm_update_2) (defgeneric jm_update_2 (this p1 p2)))
(defmethod jm_update_2 ((this AnyRandomDropCellPositionGenerator) _allBinaryGameLayerManager _geographicMapInterface)
  (declare (ignorable this _allBinaryGameLayerManager _geographicMapInterface))
  (let (_basicGeographicMapCellPositionFactory _randomFactory _tiledLayer _total _randomColumn _randomRow _geographicMapCellPosition _index)
  (declare (ignorable _basicGeographicMapCellPositionFactory _randomFactory _tiledLayer _total _randomColumn _randomRow _geographicMapCellPosition _index))
    (block jreturn
        (setf (slot-value this 'f_geographicMapInterface) _geographicMapInterface)
        (setf _basicGeographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 _geographicMapInterface))
        (setf _randomFactory (MyRandomFactory.jm_getInstance_0))
        (setf _tiledLayer (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))
        (setf _total (JR.i32 (* (jm_getColumns_0 _tiledLayer) (jm_getRows_0 _tiledLayer))))
        (setf _randomColumn 0)
        (setf _randomRow 0)
        (setf _geographicMapCellPosition nil)
        (progn
            (setf _index _total)
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (setf _randomColumn (jm_getAbsoluteNextInt_1 _randomFactory (jm_getColumns_0 _tiledLayer)))
            (setf _randomRow (jm_getAbsoluteNextInt_1 _randomFactory (jm_getRows_0 _tiledLayer)))
            (setf _geographicMapCellPosition (jm_getAt_2 _basicGeographicMapCellPositionFactory _randomColumn _randomRow))
            (if (jm_isDropAllowedAt_1 this _geographicMapCellPosition)
                (progn
                (jm_add_1 (slot-value this 'f_list) _geographicMapCellPosition))))))))))

    
(unless (fboundp 'jm_processTick_1) (defgeneric jm_processTick_1 (this p1)))
(defmethod jm_processTick_1 ((this AnyRandomDropCellPositionGenerator) _allBinaryLayerManager)
  (declare (ignorable this _allBinaryLayerManager))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "AnyRandomDropCellPositionGenerator" "BaseDropCellPositionGenerator")


(JR.classPackage "AnyRandomDropCellPositionGenerator" "org.allbinary.media.graphics.geography.map.drop")

