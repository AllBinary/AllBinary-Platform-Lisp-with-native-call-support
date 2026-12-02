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
;;;; package org.allbinary.game.input.form

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass VisibleCellPositionsSingleton (JObject)
  ((f_stationaryVisibleCellPositions :initform nil)
   (f_visibleCellPositions :initform nil)
   (f_currentlyVisibleCellPositions :initform nil)
   (f_ALL_VISIBLE_TILEDLAYER :initform nil)
   (f_simpleTiledLayer :initform nil)
   (f_paintSimpleTiledLayer :initform nil)
   (f_currentIndex :initform 0)))

(defvar VisibleCellPositionsSingleton.jcell_instance :jnone)
(defun VisibleCellPositionsSingleton.jstatic_instance ()
  (when (eq VisibleCellPositionsSingleton.jcell_instance :jnone) (setf VisibleCellPositionsSingleton.jcell_instance (VisibleCellPositionsSingleton.jnew_0)))
  VisibleCellPositionsSingleton.jcell_instance)
(defun (setf VisibleCellPositionsSingleton.jstatic_instance) (value) (setf VisibleCellPositionsSingleton.jcell_instance value))

    
(defun VisibleCellPositionsSingleton.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (VisibleCellPositionsSingleton.jstatic_instance)))))

    
(defun VisibleCellPositionsSingleton.jnew_0 ()
  (let ((this (make-instance 'VisibleCellPositionsSingleton)))
    (VisibleCellPositionsSingleton.jinit_0 this)
    this))

(defun VisibleCellPositionsSingleton.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_stationaryVisibleCellPositions) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_SHORT_ARRAY_ARRAY))
    (setf (slot-value this 'f_visibleCellPositions) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_SHORT_ARRAY_ARRAY))
    (setf (slot-value this 'f_currentlyVisibleCellPositions) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_SHORT_ARRAY_ARRAY))
    (setf (slot-value this 'f_ALL_VISIBLE_TILEDLAYER) (SimpleTiledLayer.jnew_4 0 0 0 0))
    (setf (slot-value this 'f_simpleTiledLayer) (slot-value this 'f_ALL_VISIBLE_TILEDLAYER))
    (setf (slot-value this 'f_paintSimpleTiledLayer) (slot-value this 'f_ALL_VISIBLE_TILEDLAYER))
    
  (let ()
    (block jreturn
        (jm_addListenerInterface_1 (LocalPlayerBuildingEventHandler.jm_getInstance_0) this)
        (jm_addListenerInterface_1 (ScrollMapEventHandler.jm_getInstance_0) this)))
  this)

    
(unless (fboundp 'jm_init_1) (defgeneric jm_init_1 (this p1)))
(defmethod jm_init_1 ((this VisibleCellPositionsSingleton) _simpleTiledLayer)
  (declare (ignorable this _simpleTiledLayer))
  (let (_rows _columns)
  (declare (ignorable _rows _columns))
    (block jreturn
        (setf (slot-value this 'f_paintSimpleTiledLayer) (slot-value this 'f_ALL_VISIBLE_TILEDLAYER))
        (setf (slot-value this 'f_currentIndex) 0)
        (setf _rows (jm_getRows_0 _simpleTiledLayer))
        (setf _columns (jm_getColumns_0 _simpleTiledLayer))
        (setf (slot-value this 'f_stationaryVisibleCellPositions) (JR.newArray 0 _rows _columns))
        (setf (slot-value this 'f_visibleCellPositions) (JR.newArray 0 _rows _columns))
        (setf (slot-value this 'f_currentlyVisibleCellPositions) (JR.newArray 0 _rows _columns))
        (jm_setSimpleTiledLayer_1 this _simpleTiledLayer))))

    
(unless (fboundp 'jm_onEvent_1) (defgeneric jm_onEvent_1 (this p1)))
(defmethod jm_onEvent_1 ((this VisibleCellPositionsSingleton) _eventObject)
  (declare (ignorable this _eventObject))
  (let ()
    (block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onBuildingEvent_1) (defgeneric jm_onBuildingEvent_1 (this p1)))
(defmethod jm_onBuildingEvent_1 ((this VisibleCellPositionsSingleton) _event)
  (declare (ignorable this _event))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_paintSimpleTiledLayer) (slot-value this 'f_simpleTiledLayer)))))

    
(unless (fboundp 'jm_onMoveEvent_1) (defgeneric jm_onMoveEvent_1 (this p1)))
(defmethod jm_onMoveEvent_1 ((this VisibleCellPositionsSingleton) _scrollMapEvent)
  (declare (ignorable this _scrollMapEvent))
  (let ()
    (block jreturn
        (jm_move_2 this (jm_getDx_0 _scrollMapEvent) (jm_getDy_0 _scrollMapEvent)))))

    
(unless (fboundp 'jm_addStationaryCellPositions_1) (defgeneric jm_addStationaryCellPositions_1 (this p1)))
(defmethod jm_addStationaryCellPositions_1 ((this VisibleCellPositionsSingleton) _list)
  (declare (ignorable this _list))
  (let (_cellPosition _index)
  (declare (ignorable _cellPosition _index))
    (block jreturn
        (progn
            (setf _index (JR.i32 (- (jm_size_0 _list) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _cellPosition (jm_get_1 _list _index))
            (setf (aref (aref (slot-value this 'f_stationaryVisibleCellPositions) (jm_getRow_0 _cellPosition)) (jm_getColumn_0 _cellPosition)) (JR.i32 (+ (aref (aref (slot-value this 'f_stationaryVisibleCellPositions) (jm_getRow_0 _cellPosition)) (jm_getColumn_0 _cellPosition)) 1))))
                (setf _index (JR.i32 (- _index 1)))))))))

    
(unless (fboundp 'jm_removeStationaryCellPositions_1) (defgeneric jm_removeStationaryCellPositions_1 (this p1)))
(defmethod jm_removeStationaryCellPositions_1 ((this VisibleCellPositionsSingleton) _list)
  (declare (ignorable this _list))
  (let (_cellPosition _index)
  (declare (ignorable _cellPosition _index))
    (block jreturn
        (progn
            (setf _index (JR.i32 (- (jm_size_0 _list) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _cellPosition (jm_get_1 _list _index))
            (setf (aref (aref (slot-value this 'f_stationaryVisibleCellPositions) (jm_getRow_0 _cellPosition)) (jm_getColumn_0 _cellPosition)) (JR.i32 (- (aref (aref (slot-value this 'f_stationaryVisibleCellPositions) (jm_getRow_0 _cellPosition)) (jm_getColumn_0 _cellPosition)) 1))))
                (setf _index (JR.i32 (- _index 1)))))))))

    
(unless (fboundp 'jm_update_0) (defgeneric jm_update_0 (this)))
(defmethod jm_update_0 ((this VisibleCellPositionsSingleton))
  (declare (ignorable this))
  (let (_temp _index2 _index)
  (declare (ignorable _temp _index2 _index))
    (block jreturn
        (if (= (slot-value this 'f_currentIndex) 0)
            (progn
            (setf _temp (slot-value this 'f_currentlyVisibleCellPositions))
            (setf (slot-value this 'f_currentlyVisibleCellPositions) (slot-value this 'f_visibleCellPositions))
            (setf (slot-value this 'f_visibleCellPositions) _temp)
            (progn
                (setf _index (JR.i32 (- (length (slot-value this 'f_visibleCellPositions)) 1)))
                (block jbreak (loop while (>= _index 0) do
                    (block jcontinue
                (progn
                    (setf _index2 (JR.i32 (- (length (aref (slot-value this 'f_visibleCellPositions) 0)) 1)))
                    (block jbreak (loop while (>= _index2 0) do
                        (block jcontinue
                    (setf (aref (aref (slot-value this 'f_visibleCellPositions) _index) _index2) (aref (aref (slot-value this 'f_stationaryVisibleCellPositions) _index) _index2)))
                        (setf _index2 (JR.i32 (- _index2 1)))))))
                    (setf _index (JR.i32 (- _index 1))))))))
        (setf (slot-value this 'f_currentIndex) (JR.i32 (+ (slot-value this 'f_currentIndex) 1)))
        (if (> (slot-value this 'f_currentIndex) 10)
            (progn
            (setf (slot-value this 'f_currentIndex) 0))))))

    
(unless (fboundp 'jm_shouldProcess_0) (defgeneric jm_shouldProcess_0 (this)))
(defmethod jm_shouldProcess_0 ((this VisibleCellPositionsSingleton))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (= (slot-value this 'f_currentIndex) 0)
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_addCellPositions_1) (defgeneric jm_addCellPositions_1 (this p1)))
(defmethod jm_addCellPositions_1 ((this VisibleCellPositionsSingleton) _list)
  (declare (ignorable this _list))
  (let (_cellPosition _index)
  (declare (ignorable _cellPosition _index))
    (block jreturn
        (progn
            (setf _index (JR.i32 (- (jm_size_0 _list) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _cellPosition (jm_get_1 _list _index))
            (setf (aref (aref (slot-value this 'f_visibleCellPositions) (jm_getRow_0 _cellPosition)) (jm_getColumn_0 _cellPosition)) (JR.i32 (+ (aref (aref (slot-value this 'f_visibleCellPositions) (jm_getRow_0 _cellPosition)) (jm_getColumn_0 _cellPosition)) 1))))
                (setf _index (JR.i32 (- _index 1)))))))))

    
(unless (fboundp 'jm_isVisible_1) (defgeneric jm_isVisible_1 (this p1)))
(defmethod jm_isVisible_1 ((this VisibleCellPositionsSingleton) _cellPosition)
  (declare (ignorable this _cellPosition))
  (let ()
    (block jreturn
        (if (> (aref (aref (slot-value this 'f_visibleCellPositions) (jm_getRow_0 _cellPosition)) (jm_getColumn_0 _cellPosition)) 0)
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_move_2) (defgeneric jm_move_2 (this p1 p2)))
(defmethod jm_move_2 ((this VisibleCellPositionsSingleton) _dx _dy)
  (declare (ignorable this _dx _dy))
  (let ()
    (block jreturn
        (jm_moveDXY_2 (jm_getSimpleTiledLayer_0 this) _dx _dy))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this VisibleCellPositionsSingleton) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (jm_paint_2 (slot-value this 'f_paintSimpleTiledLayer) _graphics (slot-value this 'f_currentlyVisibleCellPositions)))))

    
(unless (fboundp 'jm_setSimpleTiledLayer_1) (defgeneric jm_setSimpleTiledLayer_1 (this p1)))
(defmethod jm_setSimpleTiledLayer_1 ((this VisibleCellPositionsSingleton) _simpleTiledLayer)
  (declare (ignorable this _simpleTiledLayer))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_simpleTiledLayer) _simpleTiledLayer))))

    
(unless (fboundp 'jm_getSimpleTiledLayer_0) (defgeneric jm_getSimpleTiledLayer_0 (this)))
(defmethod jm_getSimpleTiledLayer_0 ((this VisibleCellPositionsSingleton))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_simpleTiledLayer)))))
(JR.inheritStatics "VisibleCellPositionsSingleton" "BuildingEventListenerInterface")
(JR.inheritStatics "VisibleCellPositionsSingleton" "ScrollMapEventListenerInterface")


(JR.classPackage "VisibleCellPositionsSingleton" "org.allbinary.game.input.form")

