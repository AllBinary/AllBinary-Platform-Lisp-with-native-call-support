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

(defclass BasePathFindingInfoFactory (JObject)
  ((f_logUtil :initform nil)))

(defclass BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor (JObject)
  ((f_startLineId :initform 0)
   (f_finishLineId :initform 0)
   (f_pathFindingInfoFactory :initform nil)
   (f_geographicMapInterface :initform nil)
   (f_pathFindingInfo :initform nil)
   (f_mapArray :initform nil)))

            
(defun BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jnew_4 (_pathFindingInfoFactory _geographicMapInterface _pathFindingInfo _mapArray)
  (declare (ignorable _pathFindingInfoFactory _geographicMapInterface _pathFindingInfo _mapArray))
  (let ((this (make-instance 'BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor)))
    (BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jinit_4 this _pathFindingInfoFactory _geographicMapInterface _pathFindingInfo _mapArray)
    this))

(defun BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jinit_4 (this _pathFindingInfoFactory _geographicMapInterface _pathFindingInfo _mapArray)
  (declare (ignorable this _pathFindingInfoFactory _geographicMapInterface _pathFindingInfo _mapArray))
            
            
            
            
            
            
  (let (_raceTrackGeographicMapCellTypeFactory)
  (declare (ignorable _raceTrackGeographicMapCellTypeFactory))
    (block jreturn
                (setf (slot-value this 'f_pathFindingInfoFactory) _pathFindingInfoFactory)
                (setf (slot-value this 'f_geographicMapInterface) _geographicMapInterface)
                (setf (slot-value this 'f_pathFindingInfo) _pathFindingInfo)
                (setf (slot-value this 'f_mapArray) _mapArray)
                (setf _raceTrackGeographicMapCellTypeFactory (jm_getGeographicMapCellTypeFactory_0 _geographicMapInterface))
                (setf (slot-value this 'f_startLineId) (jm_getStartType_0 _raceTrackGeographicMapCellTypeFactory))
                (setf (slot-value this 'f_finishLineId) (jm_getEndType_0 _raceTrackGeographicMapCellTypeFactory))))
  this)

            
(unless (fboundp 'jm_visit_2) (defgeneric jm_visit_2 (this p1 p2)))
(defmethod jm_visit_2 ((this BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor) _tiledLayer _cellPosition)
  (declare (ignorable this _tiledLayer _cellPosition))
  (let (_row _column _cellTypeId _geographicCellType _raceTrackGeographicMapCellTypeFactory _geographicMapCellTypeFactory _commonSeps)
  (declare (ignorable _row _column _cellTypeId _geographicCellType _raceTrackGeographicMapCellTypeFactory _geographicMapCellTypeFactory _commonSeps))
    (block jreturn
                (setf _row (jm_getRow_0 _cellPosition))
                (setf _column (jm_getColumn_0 _cellPosition))
                (handler-case (progn
                    (setf _cellTypeId (aref (aref (slot-value this 'f_mapArray) _row) _column))
                    (setf _geographicCellType (jm_getCellTypeFromMapCellTypeInt_1 (slot-value this 'f_geographicMapInterface) _cellTypeId))
                    (if (= _geographicCellType (slot-value this 'f_startLineId))
                        (progn
                        (jm_addStartPathFindingNode_2 (slot-value this 'f_pathFindingInfoFactory) (slot-value this 'f_pathFindingInfo) _cellPosition)))
                    (if (= _geographicCellType (slot-value this 'f_finishLineId))
                        (progn
                        (if (= _geographicCellType (slot-value this 'f_startLineId))
                            (progn
                            (jm_addEndPathFindingNode_2 (slot-value this 'f_pathFindingInfoFactory) (slot-value this 'f_pathFindingInfo) (jm_getInstance_7 (jm_getGeographicMapCellPositionFactoryInterface_0 (slot-value this 'f_geographicMapInterface)) (slot-value this 'f_geographicMapInterface) (jm_getColumn_0 _cellPosition) (jm_getRow_0 _cellPosition) (jm_getColumns_0 _tiledLayer) (jm_getRows_0 _tiledLayer) (jm_getCellWidth_0 _tiledLayer) (jm_getCellHeight_0 _tiledLayer))))
                            (progn
                            (jm_addEndPathFindingNode_2 (slot-value this 'f_pathFindingInfoFactory) (slot-value this 'f_pathFindingInfo) _cellPosition)))))
                    (setf _raceTrackGeographicMapCellTypeFactory (jm_getGeographicMapCellTypeFactory_0 (slot-value this 'f_geographicMapInterface)))
                    (setf _geographicMapCellTypeFactory (GeographicMapCellTypeFactory.jm_getInstance_0))
                    (if (jm_isPath_1 _raceTrackGeographicMapCellTypeFactory (jm_get_1 _geographicMapCellTypeFactory _geographicCellType))
                        (progn
                        (jm_track_1 (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0) _cellPosition))
                        (progn
                        nil)))
                    (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                    (setf _commonSeps (CommonSeps.jm_getInstance_0))
                    (jm_put_4 (slot-value (slot-value this 'f_pathFindingInfoFactory) 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value _commonSeps 'f_BRACKET_OPEN)) _row) (slot-value _commonSeps 'f_BRACKET_CLOSE)) (slot-value _commonSeps 'f_BRACKET_OPEN)) _column) "] in [") (length (slot-value this 'f_mapArray))) (slot-value _commonSeps 'f_BRACKET_CLOSE)) (slot-value _commonSeps 'f_BRACKET_OPEN)) (length (aref (slot-value this 'f_mapArray) 0))) (slot-value _commonSeps 'f_BRACKET_CLOSE))) this "visit" _e)
                    (JR.throw _e)))))))
(JR.inheritStatics "BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor" "GeographicMapCellPositionFactoryInitVisitorInterface")


(defun BasePathFindingInfoFactory.jnew_0 ()
  (let ((this (make-instance 'BasePathFindingInfoFactory)))
    (BasePathFindingInfoFactory.jinit_0 this)
    this))

(defun BasePathFindingInfoFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_init_3) (defgeneric jm_init_3 (this p1 p2 p3)))
(defmethod jm_init_3 ((this BasePathFindingInfoFactory) _geographicMapInterface _pathFindingInfo _mapArray)
  (declare (ignorable this _geographicMapInterface _pathFindingInfo _mapArray))
  (let (_raceTrackGeographicMapCellTypeFactory _row _column _cellTypeId _geographicCellType _geographicMapCellTypeFactory _commonSeps)
  (declare (ignorable _raceTrackGeographicMapCellTypeFactory _row _column _cellTypeId _geographicCellType _geographicMapCellTypeFactory _commonSeps))
    (block jreturn
        nil
        (jm_visit_1 (jm_getGeographicMapCellPositionFactory_0 _geographicMapInterface) (BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jnew_4 this _geographicMapInterface _pathFindingInfo _mapArray)))))

    
(unless (fboundp 'jm_addStartPathFindingNode_2) (defgeneric jm_addStartPathFindingNode_2 (this p1 p2)))
(defmethod jm_addStartPathFindingNode_2 ((this BasePathFindingInfoFactory) _pathFindingInfo _startGeographicMapCellPosition)
  (declare (ignorable this _pathFindingInfo _startGeographicMapCellPosition))
  (let ()
    (block jreturn
        (jm_addStartPathFindingNode_1 _pathFindingInfo (PathFindingNode.jnew_2 (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT) _startGeographicMapCellPosition)))))

    
(unless (fboundp 'jm_addEndPathFindingNode_2) (defgeneric jm_addEndPathFindingNode_2 (this p1 p2)))
(defmethod jm_addEndPathFindingNode_2 ((this BasePathFindingInfoFactory) _pathFindingInfo _endGeographicMapCellPosition)
  (declare (ignorable this _pathFindingInfo _endGeographicMapCellPosition))
  (let ()
    (block jreturn
        (jm_addEndPathFindingNode_1 _pathFindingInfo (PathFindingNode.jnew_2 (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT) _endGeographicMapCellPosition)))))

    
(unless (fboundp 'jm_getInstancePathFindingInfo_2) (defgeneric jm_getInstancePathFindingInfo_2 (this p1 p2)))
(defmethod jm_getInstancePathFindingInfo_2 ((this BasePathFindingInfoFactory) _geographicMapInterface _graphArray)
  (declare (ignorable this _geographicMapInterface _graphArray))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "BasePathFindingInfoFactory" "org.allbinary.media.graphics.geography.map.racetrack")

