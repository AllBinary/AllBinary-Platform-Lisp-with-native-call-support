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
;;;; package org.allbinary.media.graphics.geography.map.racetrack

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass RaceTrackStartPointUtil (JObject)
  ())

(defun RaceTrackStartPointUtil.jnew_0 ()
  (let ((this (make-instance 'RaceTrackStartPointUtil)))
    (RaceTrackStartPointUtil.jinit_0 this)
    this))

(defun RaceTrackStartPointUtil.jinit_0 (this)
  this)

    
(defun RaceTrackStartPointUtil.jm_get_3 (_geographicMapInterface _pathFindingInfo _index)
  (declare (ignorable _geographicMapInterface _pathFindingInfo _index))
  (let (_list _startPathFindingNode _geographicMapCellPosition _point)
  (declare (ignorable _list _startPathFindingNode _geographicMapCellPosition _point))
    (block jreturn
        (setf _list (jm_getStartPathFindingNodeList_0 _pathFindingInfo))
        (setf _startPathFindingNode (jm_get_1 _list _index))
        (setf _geographicMapCellPosition (slot-value _startPathFindingNode 'f_geographicMapCellPosition))
        (setf _point (jm_getPoint_0 _geographicMapCellPosition))
        (return-from jreturn (jm_createXY_2 (PointFactory.jm_getInstance_0) (jm_getX_0 _point) (JR.i32 (+ (jm_getY_0 _point) (jm_getHalfCellHeight_0 (jm_getAllBinaryTiledLayer_0 _geographicMapInterface)))))))))


(JR.classPackage "RaceTrackStartPointUtil" "org.allbinary.media.graphics.geography.map.racetrack")

