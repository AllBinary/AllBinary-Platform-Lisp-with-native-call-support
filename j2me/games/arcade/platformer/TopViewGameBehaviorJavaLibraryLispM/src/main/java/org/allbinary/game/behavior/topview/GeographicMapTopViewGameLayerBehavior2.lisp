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

(defclass GeographicMapTopViewGameLayerBehavior2 (GeographicMapTopViewLayerBehavior)
  ((f_gravityUtil :initform nil)
   (f_geographicMapBehavior :initform nil)
   (f_autoStepBlocks :initform nil)
   (f_offsetY :initform 0)
   (f_previousGeographicMapCellPosition :initform nil)))

    
(defun GeographicMapTopViewGameLayerBehavior2.jnew_3 (_maxGravityActionIndex _autoStepBlocks _offsetY)
  (declare (ignorable _maxGravityActionIndex _autoStepBlocks _offsetY))
  (let ((this (make-instance 'GeographicMapTopViewGameLayerBehavior2)))
    (GeographicMapTopViewGameLayerBehavior2.jinit_3 this _maxGravityActionIndex _autoStepBlocks _offsetY)
    this))

(defun GeographicMapTopViewGameLayerBehavior2.jinit_3 (this _maxGravityActionIndex _autoStepBlocks _offsetY)
  (declare (ignorable this _maxGravityActionIndex _autoStepBlocks _offsetY))
  (let ()
    (block jreturn
        (progn (JR.superInit "GeographicMapTopViewLayerBehavior" 1 this _maxGravityActionIndex)
    (setf (slot-value this 'f_gravityUtil) (GravityUtil.jm_getInstance_0))
    (setf (slot-value this 'f_geographicMapBehavior) (MultiGeographicMapBehavior.jnew_0))
    
    
    (setf (slot-value this 'f_previousGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) nil)
        (setf (slot-value this 'f_autoStepBlocks) _autoStepBlocks)
        (setf (slot-value this 'f_offsetY) _offsetY)))
  this)

    
(unless (fboundp 'jm_gravity_4) (defgeneric jm_gravity_4 (this p1 p2 p3 p4)))
(defmethod jm_gravity_4 ((this GeographicMapTopViewGameLayerBehavior2) _velocityProperties _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition)
  (declare (ignorable this _velocityProperties _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition))
  (let (_hasSolidBlock)
  (declare (ignorable _hasSolidBlock))
    (block jreturn
        (if (not (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (jm_getCellTypeAt_3 (slot-value this 'f_geographicMapBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition)
            (setf _hasSolidBlock (jm_hasSolidBlock_2 this _geographicMapInterfaceArray _geographicMapCellTypeArray))
            (if (not _hasSolidBlock)
                (progn
                (jm_process_2 (slot-value this 'f_gravityUtil) _velocityProperties (slot-value (slot-value this 'f_gravityUtil) 'f_GAME_GRAVITY_VELOCITY))
                (jm_limitXYToForwardAndReverseMaxVelocity_0 _velocityProperties)
                (jm_gravity_0 this))
                (progn
                nil)))))))

    
(unless (fboundp 'jm_getPositionTopLeft_4) (defgeneric jm_getPositionTopLeft_4 (this p1 p2 p3 p4)))
(defmethod jm_getPositionTopLeft_4 ((this GeographicMapTopViewGameLayerBehavior2) _geographicMapInterfaceArray _layer _x _y)
  (declare (ignorable this _geographicMapInterfaceArray _layer _x _y))
  (let (_xCellPosition _yCellPosition)
  (declare (ignorable _xCellPosition _yCellPosition))
    (block jreturn
        (setf _xCellPosition (JR.i32 (+ (jm_getXP_0 _layer) (JR.i32 (- _x)))))
        (setf _yCellPosition (JR.i32 (+ (jm_getYP_0 _layer) (JR.i32 (- _y)))))
        (return-from jreturn (jm_getCellPositionAtXYNoThrow_2 (aref _geographicMapInterfaceArray 0) _xCellPosition _yCellPosition)))))

    
(unless (fboundp 'jm_getPositionTopRight_4) (defgeneric jm_getPositionTopRight_4 (this p1 p2 p3 p4)))
(defmethod jm_getPositionTopRight_4 ((this GeographicMapTopViewGameLayerBehavior2) _geographicMapInterfaceArray _layer _x _y)
  (declare (ignorable this _geographicMapInterfaceArray _layer _x _y))
  (let (_xCellPosition _yCellPosition)
  (declare (ignorable _xCellPosition _yCellPosition))
    (block jreturn
        (setf _xCellPosition (JR.i32 (+ (JR.i32 (+ (jm_getXP_0 _layer) (JR.i32 (- _x)))) (jm_getWidth_0 _layer))))
        (setf _yCellPosition (JR.i32 (+ (jm_getYP_0 _layer) (JR.i32 (- _y)))))
        (return-from jreturn (jm_getCellPositionAtXYNoThrow_2 (aref _geographicMapInterfaceArray 0) _xCellPosition _yCellPosition)))))

    
(unless (fboundp 'jm_getPositionBottomLeft_4) (defgeneric jm_getPositionBottomLeft_4 (this p1 p2 p3 p4)))
(defmethod jm_getPositionBottomLeft_4 ((this GeographicMapTopViewGameLayerBehavior2) _geographicMapInterfaceArray _layer _x _y)
  (declare (ignorable this _geographicMapInterfaceArray _layer _x _y))
  (let (_xCellPosition _yCellPosition)
  (declare (ignorable _xCellPosition _yCellPosition))
    (block jreturn
        (setf _xCellPosition (JR.i32 (+ (jm_getXP_0 _layer) (JR.i32 (- _x)))))
        (setf _yCellPosition (JR.i32 (+ (JR.i32 (+ (jm_getYP_0 _layer) (JR.i32 (- _y)))) (jm_getHeight_0 _layer))))
        (return-from jreturn (jm_getCellPositionAtXYNoThrow_2 (aref _geographicMapInterfaceArray 0) _xCellPosition _yCellPosition)))))

    
(unless (fboundp 'jm_getPositionBottomRight_4) (defgeneric jm_getPositionBottomRight_4 (this p1 p2 p3 p4)))
(defmethod jm_getPositionBottomRight_4 ((this GeographicMapTopViewGameLayerBehavior2) _geographicMapInterfaceArray _layer _x _y)
  (declare (ignorable this _geographicMapInterfaceArray _layer _x _y))
  (let (_xCellPosition _yCellPosition)
  (declare (ignorable _xCellPosition _yCellPosition))
    (block jreturn
        (setf _xCellPosition (JR.i32 (+ (JR.i32 (+ (jm_getXP_0 _layer) (JR.i32 (- _x)))) (jm_getWidth_0 _layer))))
        (setf _yCellPosition (JR.i32 (+ (JR.i32 (+ (jm_getYP_0 _layer) (JR.i32 (- _y)))) (jm_getHeight_0 _layer))))
        (return-from jreturn (jm_getCellPositionAtXYNoThrow_2 (aref _geographicMapInterfaceArray 0) _xCellPosition _yCellPosition)))))

    
(unless (fboundp 'jm_getLeftPosition_2) (defgeneric jm_getLeftPosition_2 (this p1 p2)))
(defmethod jm_getLeftPosition_2 ((this GeographicMapTopViewGameLayerBehavior2) _geographicMapInterfaceArray _layer)
  (declare (ignorable this _geographicMapInterfaceArray _layer))
  (let (_xCellPosition _yCellPosition)
  (declare (ignorable _xCellPosition _yCellPosition))
    (block jreturn
        (setf _xCellPosition (jm_getXP_0 _layer))
        (setf _yCellPosition (JR.i32 (+ (jm_getYP_0 _layer) (jm_getHeight_0 _layer))))
        (return-from jreturn (jm_getCellPositionAtXYNoThrow_2 (aref _geographicMapInterfaceArray 0) _xCellPosition _yCellPosition)))))

    
(unless (fboundp 'jm_getRightPosition_2) (defgeneric jm_getRightPosition_2 (this p1 p2)))
(defmethod jm_getRightPosition_2 ((this GeographicMapTopViewGameLayerBehavior2) _geographicMapInterfaceArray _layer)
  (declare (ignorable this _geographicMapInterfaceArray _layer))
  (let (_xCellPosition _yCellPosition)
  (declare (ignorable _xCellPosition _yCellPosition))
    (block jreturn
        (setf _xCellPosition (JR.i32 (+ (jm_getXP_0 _layer) (jm_getWidth_0 _layer))))
        (setf _yCellPosition (JR.i32 (+ (jm_getYP_0 _layer) (jm_getHeight_0 _layer))))
        (return-from jreturn (jm_getCellPositionAtXYNoThrow_2 (aref _geographicMapInterfaceArray 0) _xCellPosition _yCellPosition)))))

    
(unless (fboundp 'jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6) (defgeneric jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 ((this GeographicMapTopViewGameLayerBehavior2) _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y))
  (let (_geographicMapCellPosition _topLeftGeographicMapCellPosition _topRightGeographicMapCellPosition _bottomLeftGeographicMapCellPosition _bottomRightGeographicMapCellPosition)
  (declare (ignorable _geographicMapCellPosition _topLeftGeographicMapCellPosition _topRightGeographicMapCellPosition _bottomLeftGeographicMapCellPosition _bottomRightGeographicMapCellPosition))
    (block jreturn
        (setf _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (setf _topLeftGeographicMapCellPosition (jm_getPositionTopLeft_4 this _geographicMapInterfaceArray _layer _x _y))
        (setf _geographicMapCellPosition (jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 this _geographicMapInterfaceArray _geographicMapCellTypeArray _topLeftGeographicMapCellPosition _velocityProperties _layer))
        (if (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (progn
            (return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))
        (setf _topRightGeographicMapCellPosition (jm_getPositionTopRight_4 this _geographicMapInterfaceArray _layer _x _y))
        (setf _geographicMapCellPosition (jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 this _geographicMapInterfaceArray _geographicMapCellTypeArray _topRightGeographicMapCellPosition _velocityProperties _layer))
        (if (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (progn
            (return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))
        (setf _bottomLeftGeographicMapCellPosition (jm_getPositionBottomLeft_4 this _geographicMapInterfaceArray _layer _x _y))
        (setf _geographicMapCellPosition (jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 this _geographicMapInterfaceArray _geographicMapCellTypeArray _bottomLeftGeographicMapCellPosition _velocityProperties _layer))
        (if (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (progn
            (return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))
        (setf _bottomRightGeographicMapCellPosition (jm_getPositionBottomRight_4 this _geographicMapInterfaceArray _layer _x _y))
        (setf _geographicMapCellPosition (jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 this _geographicMapInterfaceArray _geographicMapCellTypeArray _bottomRightGeographicMapCellPosition _velocityProperties _layer))
        (if (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (progn
            nil)
            (progn
            nil))
        (return-from jreturn _geographicMapCellPosition))))

    
(unless (fboundp 'jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5) (defgeneric jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 ((this GeographicMapTopViewGameLayerBehavior2) _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer))
  (let (_possibleStepGeographicMapCellPosition _tiledLayer _hasSolidBlock _hasOffMap)
  (declare (ignorable _possibleStepGeographicMapCellPosition _tiledLayer _hasSolidBlock _hasOffMap))
    (block jreturn
        (if (not (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (setf _possibleStepGeographicMapCellPosition _geographicMapCellPosition)
            (setf _tiledLayer (jm_getAllBinaryTiledLayer_0 (aref _geographicMapInterfaceArray 0)))
            (if (and (and (and (> (jm_getColumn_0 _possibleStepGeographicMapCellPosition) 0) (> (jm_getRow_0 _possibleStepGeographicMapCellPosition) 0)) (< (jm_getColumn_0 _possibleStepGeographicMapCellPosition) (jm_getColumns_0 _tiledLayer))) (< (jm_getRow_0 _possibleStepGeographicMapCellPosition) (jm_getRows_0 _tiledLayer)))
                (progn
                (jm_getCellTypeAt_3 (slot-value this 'f_geographicMapBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _possibleStepGeographicMapCellPosition)
                (setf _hasSolidBlock (jm_hasSolidBlock_2 this _geographicMapInterfaceArray _geographicMapCellTypeArray))
                (setf _hasOffMap (jm_isOffMap_2 this _geographicMapInterfaceArray _geographicMapCellTypeArray))
                (if (or _hasSolidBlock _hasOffMap)
                    (progn
                    (setf (slot-value this 'f_previousGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
                    (return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
                    (progn
                    (setf (slot-value this 'f_previousGeographicMapCellPosition) _possibleStepGeographicMapCellPosition)
                    (return-from jreturn _possibleStepGeographicMapCellPosition))))))
            (progn
            nil))
        (setf (slot-value this 'f_previousGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))

    
(unless (fboundp 'jm_moveAndLand_7) (defgeneric jm_moveAndLand_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_moveAndLand_7 ((this GeographicMapTopViewGameLayerBehavior2) _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer _x _y)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer _x _y))
  (let (_topViewCharacterInterface)
  (declare (ignorable _topViewCharacterInterface))
    (block jreturn
        (if (not (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (setf _topViewCharacterInterface _layer)
            (jm_terrainMove_4 _topViewCharacterInterface _geographicMapInterfaceArray _geographicMapCellTypeArray _x _y))
            (progn
            nil)))))

    
(unless (fboundp 'jm_move_6) (defgeneric jm_move_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_move_6 ((this GeographicMapTopViewGameLayerBehavior2) _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y))
  (let (_geographicMapCellPosition)
  (declare (ignorable _geographicMapCellPosition))
    (block jreturn
        (setf _geographicMapCellPosition (jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y))
        (jm_moveAndLand_7 this _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer _x _y)
        (if (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (progn
            (return-from jreturn nil))
            (progn
            (return-from jreturn t))))))

    
(unless (fboundp 'jm_left_4) (defgeneric jm_left_4 (this p1 p2 p3 p4)))
(defmethod jm_left_4 ((this GeographicMapTopViewGameLayerBehavior2) _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer))
  (let (_geographicMapCellPosition _possibleStepGeographicMapCellPosition _hasSolidBlock _topViewCharacterInterface)
  (declare (ignorable _geographicMapCellPosition _possibleStepGeographicMapCellPosition _hasSolidBlock _topViewCharacterInterface))
    (block jreturn
        (setf _geographicMapCellPosition (jm_getLeftPosition_2 this _geographicMapInterfaceArray _layer))
        (if (not (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (setf _possibleStepGeographicMapCellPosition (jm_getAt_2 (jm_getGeographicMapCellPositionFactory_0 (aref _geographicMapInterfaceArray 0)) (jm_getColumn_0 _geographicMapCellPosition) (JR.i32 (- (jm_getRow_0 _geographicMapCellPosition) 1))))
            (jm_getCellTypeAt_3 (slot-value this 'f_geographicMapBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _possibleStepGeographicMapCellPosition)
            (setf _hasSolidBlock (jm_hasSolidBlock_2 this _geographicMapInterfaceArray _geographicMapCellTypeArray))
            (if _hasSolidBlock
                (progn
                (if (slot-value this 'f_autoStepBlocks)
                    (progn
                    (setf _topViewCharacterInterface _layer)
                    (jm_leftp_0 _topViewCharacterInterface))
                    (progn
                    (jm_setint_1 (jm_getVelocityXBasicDecimalP_0 _velocityProperties) 0))))
                (progn
                (setf _topViewCharacterInterface _layer)
                (jm_leftp_0 _topViewCharacterInterface))))))))

    
(unless (fboundp 'jm_right_4) (defgeneric jm_right_4 (this p1 p2 p3 p4)))
(defmethod jm_right_4 ((this GeographicMapTopViewGameLayerBehavior2) _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer))
  (let (_geographicMapCellPosition _possibleStepGeographicMapCellPosition _hasSolidBlock _topViewCharacterInterface)
  (declare (ignorable _geographicMapCellPosition _possibleStepGeographicMapCellPosition _hasSolidBlock _topViewCharacterInterface))
    (block jreturn
        (setf _geographicMapCellPosition (jm_getRightPosition_2 this _geographicMapInterfaceArray _layer))
        (if (not (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (setf _possibleStepGeographicMapCellPosition (jm_getAt_2 (jm_getGeographicMapCellPositionFactory_0 (aref _geographicMapInterfaceArray 0)) (jm_getColumn_0 _geographicMapCellPosition) (JR.i32 (- (jm_getRow_0 _geographicMapCellPosition) 1))))
            (jm_getCellTypeAt_3 (slot-value this 'f_geographicMapBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _possibleStepGeographicMapCellPosition)
            (setf _hasSolidBlock (jm_hasSolidBlock_2 this _geographicMapInterfaceArray _geographicMapCellTypeArray))
            (if _hasSolidBlock
                (progn
                (if (slot-value this 'f_autoStepBlocks)
                    (progn
                    (setf _topViewCharacterInterface _layer)
                    (jm_rightp_0 _topViewCharacterInterface))
                    (progn
                    (jm_setint_1 (jm_getVelocityXBasicDecimalP_0 _velocityProperties) 0))))
                (progn
                (setf _topViewCharacterInterface _layer)
                (jm_rightp_0 _topViewCharacterInterface))))))))
(JR.inheritStatics "GeographicMapTopViewGameLayerBehavior2" "GeographicMapTopViewLayerBehavior")


(JR.classPackage "GeographicMapTopViewGameLayerBehavior2" "org.allbinary.game.behavior.topview")

