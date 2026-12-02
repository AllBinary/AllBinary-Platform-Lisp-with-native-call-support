;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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

(defclass PathAnimation (Animation)
  ((f_logUtil :initform nil)
   (f_linePathAnimation :initform nil)
   (f_pathFindingLayer :initform nil)
   (f_allBinaryGameLayerManagerP :initform nil)
   (f_startColor :initform nil)
   (f_middleColor :initform nil)
   (f_endColor :initform nil)))

    
(defun PathAnimation.jnew_2 (_pathFindingLayer _linePathAnimation)
  (declare (ignorable _pathFindingLayer _linePathAnimation))
  (let ((this (make-instance 'PathAnimation)))
    (PathAnimation.jinit_2 this _pathFindingLayer _linePathAnimation)
    this))

(defun PathAnimation.jinit_2 (this _pathFindingLayer _linePathAnimation)
  (declare (ignorable this _pathFindingLayer _linePathAnimation))
  (JR.superInit "Animation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_allBinaryGameLayerManagerP) (AllBinaryGameLayerManager.jm_getNullInstance_0))
    (setf (slot-value this 'f_startColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED))
    (setf (slot-value this 'f_middleColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLUE))
    (setf (slot-value this 'f_endColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_GREEN))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_pathFindingLayer) _pathFindingLayer)
        (setf (slot-value this 'f_linePathAnimation) _linePathAnimation)))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(defmethod jm_setAllBinaryGameLayerManager_1 ((this PathAnimation) _allBinaryGameLayerManager)
  (declare (ignorable this _allBinaryGameLayerManager))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_allBinaryGameLayerManagerP) _allBinaryGameLayerManager))))

    
(unless (fboundp 'jm_nextFrame_0) (defgeneric jm_nextFrame_0 (this)))
(defmethod jm_nextFrame_0 ((this PathAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_paintXY_3) (defgeneric jm_paintXY_3 (this p1 p2 p3)))
(defmethod jm_paintXY_3 ((this PathAnimation) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let (_waypointBehaviorBase _geographicMapCellHistory _list _size _geographicMapCompositeInterface _geographicMapInterface _tiledLayer _geographicMapCellPosition _nextPoint _point _start _index)
  (declare (ignorable _waypointBehaviorBase _geographicMapCellHistory _list _size _geographicMapCompositeInterface _geographicMapInterface _tiledLayer _geographicMapCellPosition _nextPoint _point _start _index))
    (block jreturn
        (handler-case (progn
            (setf _waypointBehaviorBase (jm_getWaypointBehavior_0 (slot-value this 'f_pathFindingLayer)))
            (if (not (null _waypointBehaviorBase))
                (progn
                (setf _geographicMapCellHistory (jm_getCurrentGeographicMapCellHistory_0 _waypointBehaviorBase))
                (setf _list (jm_getTracked_0 _geographicMapCellHistory))
                (setf _size (jm_size_0 _list))
                (if (> _size 0)
                    (progn
                    (setf _geographicMapCompositeInterface (slot-value this 'f_allBinaryGameLayerManagerP))
                    (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
                    (setf _tiledLayer (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))
                    (setf _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
                    (setf _nextPoint nil)
                    (setf _point nil)
                    (setf _start (JR.i32 (- _size 2)))
                    (progn
                        (setf _index 0)
                        (block jbreak (loop while (< _index (JR.i32 (- _size 1))) do
                            (block jcontinue
                        (if (= _index _start)
                            (progn
                            (jm_setBasicColorP_1 this (slot-value this 'f_startColor))
                            (jm_setBasicColorP3_3 (slot-value this 'f_basicSetColorUtil) _graphics (jm_getBasicColorP_0 this) (jm_getColor_0 this)))
                            (if (jm_isVisited_1 _geographicMapCellHistory _geographicMapCellPosition)
                            (progn
                            (jm_setBasicColorP_1 this (slot-value this 'f_endColor))
                            (jm_setBasicColorP3_3 (slot-value this 'f_basicSetColorUtil) _graphics (jm_getBasicColorP_0 this) (jm_getColor_0 this)))
                            (progn
                            (jm_setBasicColorP_1 this (slot-value this 'f_middleColor))
                            (jm_setBasicColorP3_3 (slot-value this 'f_basicSetColorUtil) _graphics (jm_getBasicColorP_0 this) (jm_getColor_0 this)))))
                        (setf _geographicMapCellPosition (jm_get_1 _list _index))
                        (setf _point (jm_getMidPoint_0 _geographicMapCellPosition))
                        (setf _geographicMapCellPosition (jm_get_1 _list (JR.i32 (+ _index 1))))
                        (setf _nextPoint (jm_getMidPoint_0 _geographicMapCellPosition))
                        (jm_paint_4 (slot-value this 'f_linePathAnimation) _graphics _point _nextPoint _tiledLayer))
                            (setf _index (JR.i32 (+ _index 1)))))))))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_putF_3 (slot-value this 'f_logUtil) "Cleared Target" this (slot-value (CanvasStrings.jm_getInstance_0) 'f_PAINT))))))))
(JR.inheritStatics "PathAnimation" "Animation")


(JR.classPackage "PathAnimation" "org.allbinary.game.layer")

