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
;;;; package org.allbinary.game.layer.geographic.map

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass MiniMapLayer (AllBinaryLayer)
  ((f_allBinaryTiledLayer :initform nil)
   (f_geographicMapCellPositionFactory :initform nil)
   (f_list :initform nil)
   (f_basicColorList :initform nil)
   (f_positionList :initform nil)
   (f_animationInterface :initform nil)))

    
(defun MiniMapLayer.jnew_2 (_geographicMapInterface _viewPosition)
  (declare (ignorable _geographicMapInterface _viewPosition))
  (let ((this (make-instance 'MiniMapLayer)))
    (MiniMapLayer.jinit_2 this _geographicMapInterface _viewPosition)
    this))

(defun MiniMapLayer.jinit_2 (this _geographicMapInterface _viewPosition)
  (declare (ignorable this _geographicMapInterface _viewPosition))
  (let ()
    (block jreturn
        (progn (JR.superInit "AllBinaryLayer" 3 this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Rectangle.jnew_3 (jm_createXY_2 (PointFactory.jm_getInstance_0) 0 (jm_getY_0 _viewPosition)) (jm_getWidth_0 (jm_getAllBinaryTiledLayer_0 _geographicMapInterface)) (jm_getHeight_0 (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))) _viewPosition)
    
    
    
    
    
     nil)
        (setf (slot-value this 'f_allBinaryTiledLayer) (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))
        (setf (slot-value this 'f_geographicMapCellPositionFactory) (jm_getGeographicMapCellPositionFactory_0 _geographicMapInterface))
        (setf (slot-value this 'f_animationInterface) (CircleFilledAnimation.jnew_3 (jm_getCellWidth_0 (slot-value this 'f_allBinaryTiledLayer)) (jm_getCellHeight_0 (slot-value this 'f_allBinaryTiledLayer)) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE)))
        (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
        (setf (slot-value this 'f_basicColorList) (BasicArrayListD.jnew_0))
        (setf (slot-value this 'f_positionList) (BasicArrayListD.jnew_0))
        (jm_addListener_1 (GeographicMapCellPositionEventHandler.jm_getInstance_0) this)
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this MiniMapLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_setPosition_3 (slot-value this 'f_allBinaryTiledLayer) (slot-value this 'f_x) (slot-value this 'f_y) (slot-value this 'f_z)))))

    
(unless (fboundp 'jm_onEvent_1) (defgeneric jm_onEvent_1 (this p1)))
(defmethod jm_onEvent_1 ((this MiniMapLayer) _eventObject)
  (declare (ignorable this _eventObject))
  (let ()
    (block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onRemoveGeographicMapCellPositionEvent_1) (defgeneric jm_onRemoveGeographicMapCellPositionEvent_1 (this p1)))
(defmethod jm_onRemoveGeographicMapCellPositionEvent_1 ((this MiniMapLayer) _geographicMapCellPositionEvent)
  (declare (ignorable this _geographicMapCellPositionEvent))
  (let (_colorCompositeInterface _index)
  (declare (ignorable _colorCompositeInterface _index))
    (block jreturn
        (setf _colorCompositeInterface (jm_getSource_0 _geographicMapCellPositionEvent))
        (setf _index (jm_indexOf_1 (slot-value this 'f_list) _colorCompositeInterface))
        (if (>= _index 0)
            (progn
            (jm_removeAt_1 (slot-value this 'f_list) _index)
            (jm_removeAt_1 (slot-value this 'f_basicColorList) _index)
            (jm_removeAt_1 (slot-value this 'f_positionList) _index))))))

    
(unless (fboundp 'jm_onGeographicMapCellPositionEvent_1) (defgeneric jm_onGeographicMapCellPositionEvent_1 (this p1)))
(defmethod jm_onGeographicMapCellPositionEvent_1 ((this MiniMapLayer) _geographicMapCellPositionEvent)
  (declare (ignorable this _geographicMapCellPositionEvent))
  (let (_colorCompositeInterface _layerIndex _size _nextColorCompositeInterface _index _geographicMapCellPosition _point _basicColor)
  (declare (ignorable _colorCompositeInterface _layerIndex _size _nextColorCompositeInterface _index _geographicMapCellPosition _point _basicColor))
    (block jreturn
        (setf _colorCompositeInterface (jm_getSource_0 _geographicMapCellPositionEvent))
        (setf _layerIndex (JR.i32 (- 1)))
        (setf _size (jm_size_0 (slot-value this 'f_list)))
        (setf _nextColorCompositeInterface nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _nextColorCompositeInterface (jm_get_1 (slot-value this 'f_list) _index))
            (if (eq _nextColorCompositeInterface _colorCompositeInterface)
                (progn
                (setf _layerIndex _index)
                (return-from jbreak))))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf _geographicMapCellPosition (jm_getInstance_1 (slot-value this 'f_geographicMapCellPositionFactory) (jm_getGeographicMapCellPosition_0 _geographicMapCellPositionEvent)))
        (setf _point (jm_getPoint_0 _geographicMapCellPosition))
        (if (= _layerIndex (JR.i32 (- 1)))
            (progn
            (jm_add_1 (slot-value this 'f_list) _colorCompositeInterface)
            (setf _basicColor (jm_getBasicColorP_0 _colorCompositeInterface))
            (jm_add_1 (slot-value this 'f_basicColorList) _basicColor)
            (jm_add_1 (slot-value this 'f_positionList) _point)
            (setf _layerIndex (JR.i32 (- (jm_size_0 (slot-value this 'f_basicColorList)) 1))))
            (progn
            (jm_set_2 (slot-value this 'f_positionList) _layerIndex _point))))))

    
(unless (fboundp 'jm_paintDots_1) (defgeneric jm_paintDots_1 (this p1)))
(defmethod jm_paintDots_1 ((this MiniMapLayer) _graphics)
  (declare (ignorable this _graphics))
  (let (_localPositionList _localBasicColorList _length _point _basicColor _index)
  (declare (ignorable _localPositionList _localBasicColorList _length _point _basicColor _index))
    (block jreturn
        (setf _localPositionList (slot-value this 'f_positionList))
        (setf _localBasicColorList (slot-value this 'f_basicColorList))
        (setf _length (jm_size_0 _localPositionList))
        (setf _point nil)
        (setf _basicColor nil)
        (progn
            (setf _index _length)
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (setf _point (jm_get_1 _localPositionList _index))
            (setf _basicColor (jm_get_1 _localBasicColorList _index))
            (jm_setColor_1 _graphics (jm_intValue_0 _basicColor))
            (jm_setBasicColorP_1 (slot-value this 'f_animationInterface) _basicColor)
            (jm_paintXY_3 (slot-value this 'f_animationInterface) _graphics (JR.i32 (+ (jm_getX_0 _point) (slot-value this 'f_x))) (JR.i32 (+ (jm_getY_0 _point) (slot-value this 'f_y)))))))))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this MiniMapLayer) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (jm_paint_1 (slot-value this 'f_allBinaryTiledLayer) _graphics)
        (jm_paintDots_1 this _graphics))))
(JR.inheritStatics "MiniMapLayer" "AllBinaryLayer")
(JR.inheritStatics "MiniMapLayer" "GeographicMapCellPositionEventListenerInterface")


(JR.classPackage "MiniMapLayer" "org.allbinary.game.layer.geographic.map")

