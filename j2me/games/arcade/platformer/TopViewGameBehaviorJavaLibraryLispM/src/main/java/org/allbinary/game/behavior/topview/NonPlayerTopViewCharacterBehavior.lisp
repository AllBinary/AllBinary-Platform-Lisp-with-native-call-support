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

(defclass NonPlayerTopViewCharacterBehavior (TopViewCharacterBehavior)
  ((f_geographicMapBehavior :initform nil)
   (f_CLIFF :initform nil)))

(defun NonPlayerTopViewCharacterBehavior.jnew_0 ()
  (let ((this (make-instance 'NonPlayerTopViewCharacterBehavior)))
    (NonPlayerTopViewCharacterBehavior.jinit_0 this)
    this))

(defun NonPlayerTopViewCharacterBehavior.jinit_0 (this)
  (JR.superInit "TopViewCharacterBehavior" 0 this)
    (setf (slot-value this 'f_geographicMapBehavior) (MultiGeographicMapBehavior.jnew_0))
    (setf (slot-value this 'f_CLIFF) (BasicTerrainInfo.jnew_1 (slot-value (AngleFactory.jm_getInstance_0) 'f_DOWN)))
  this)

    
(unless (fboundp 'jm_terrainEvent_7) (defgeneric jm_terrainEvent_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_terrainEvent_7 ((this NonPlayerTopViewCharacterBehavior) _layer _direction _x _y _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition)
  (declare (ignorable this _layer _direction _x _y _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition))
  (let (_maxColumns _nextTerrainGeographicMapCellPosition _geographicMapCellPositionFactory _hasSolidBlock _terrainEvent)
  (declare (ignorable _maxColumns _nextTerrainGeographicMapCellPosition _geographicMapCellPositionFactory _hasSolidBlock _terrainEvent))
    (block jreturn
        (setf _maxColumns (jm_getColumns_0 (jm_getAllBinaryTiledLayer_0 (aref _geographicMapInterfaceArray 0))))
        (if (and (> (jm_getColumn_0 _geographicMapCellPosition) 0) (< (jm_getColumn_0 _geographicMapCellPosition) _maxColumns))
            (progn
            (setf _nextTerrainGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (setf _geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 (aref _geographicMapInterfaceArray 0)))
            (if (eq _direction (slot-value (DirectionFactory.jm_getInstance_0) 'f_LEFT))
                (progn
                (setf _nextTerrainGeographicMapCellPosition (jm_getAt_2 _geographicMapCellPositionFactory (JR.i32 (- (jm_getColumn_0 _geographicMapCellPosition) 1)) (jm_getRow_0 _geographicMapCellPosition))))
                (if (eq _direction (slot-value (DirectionFactory.jm_getInstance_0) 'f_RIGHT))
                (progn
                (setf _nextTerrainGeographicMapCellPosition (jm_getAt_2 _geographicMapCellPositionFactory (JR.i32 (+ (jm_getColumn_0 _geographicMapCellPosition) 1)) (jm_getRow_0 _geographicMapCellPosition))))))
            (jm_getCellTypeAt_3 (slot-value this 'f_geographicMapBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _nextTerrainGeographicMapCellPosition)
            (setf _hasSolidBlock (jm_hasSolidBlock_2 this _geographicMapInterfaceArray _geographicMapCellTypeArray))
            (if (not _hasSolidBlock)
                (progn
                (setf _terrainEvent (jm_getNext_1 (TerrainEventCircularStaticPool.jm_getInstance_0) (slot-value this 'f_CLIFF)))
                (jm_fireEvent_1 (TerrainEventHandler.jm_getInstance_1 _layer) _terrainEvent))))))))

    
(unless (fboundp 'jm_terrainMove_4) (defgeneric jm_terrainMove_4 (this p1 p2 p3 p4)))
(defmethod jm_terrainMove_4 ((this NonPlayerTopViewCharacterBehavior) _layer _geographicMapInterfaceArray _x _y)
  (declare (ignorable this _layer _geographicMapInterfaceArray _x _y))
  (let ()
    (block jreturn
        (jm_moveDXY_2 _layer _x _y))))
(JR.inheritStatics "NonPlayerTopViewCharacterBehavior" "TopViewCharacterBehavior")


(JR.classPackage "NonPlayerTopViewCharacterBehavior" "org.allbinary.game.behavior.topview")

