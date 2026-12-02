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

(defclass BaseRaceTrackGeographicMap (BasicGeographicMap)
  ((f_logUtil :initform nil)
   (f_raceTrackInfo :initform nil)
   (f_raceTrackData :initform nil)
   (f_miniGeographicMap :initform nil)))

    
(defun BaseRaceTrackGeographicMap.jnew_7 (_raceTrackInfo _raceTrackData _tiledLayer _miniGeographicMap _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory)
  (declare (ignorable _raceTrackInfo _raceTrackData _tiledLayer _miniGeographicMap _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory))
  (let ((this (make-instance 'BaseRaceTrackGeographicMap)))
    (BaseRaceTrackGeographicMap.jinit_7 this _raceTrackInfo _raceTrackData _tiledLayer _miniGeographicMap _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory)
    this))

(defun BaseRaceTrackGeographicMap.jinit_7 (this _raceTrackInfo _raceTrackData _tiledLayer _miniGeographicMap _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory)
  (declare (ignorable this _raceTrackInfo _raceTrackData _tiledLayer _miniGeographicMap _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory))
  (let (_miniTiledLayer _error _commonStrings)
  (declare (ignorable _miniTiledLayer _error _commonStrings))
    (block jreturn
        (progn (JR.superInit "BasicGeographicMap" 9 this (jm_getId_0 _raceTrackInfo) (jm_getName_0 _raceTrackInfo) (jm_getCellTypeIdToGeographicMapCellTypeArray_0 _raceTrackData) _tiledLayer (jm_getForegroundBasicColor_0 _raceTrackInfo) (jm_getBackgroundBasicColor_0 _raceTrackInfo) _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
     nil)
        (setf (slot-value this 'f_raceTrackInfo) _raceTrackInfo)
        (setf (slot-value this 'f_raceTrackData) _raceTrackData)
        (setf (slot-value this 'f_miniGeographicMap) _miniGeographicMap)
        (setf _miniTiledLayer (jm_getAllBinaryTiledLayer_0 (slot-value this 'f_miniGeographicMap)))
        (if (/= (jm_getColumns_0 _miniTiledLayer) (jm_getColumns_0 (jm_getGeographicMapCellPositionFactory_0 this)))
            (progn
            (setf _error (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "RaceTrackMap has incorrect Mini Map columns: ") (jm_getColumns_0 _miniTiledLayer)) " != ") (jm_getColumns_0 (jm_getGeographicMapCellPositionFactory_0 this)))))
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 (slot-value this 'f_logUtil) (slot-value _commonStrings 'f_EXCEPTION) this (slot-value _commonStrings 'f_CONSTRUCTOR))
            (JR.throw (JR.newException "Exception" _error))))
        (if (/= (jm_getRows_0 _miniTiledLayer) (jm_getRows_0 (jm_getGeographicMapCellPositionFactory_0 this)))
            (progn
            (setf _error "RaceTrackMap has incorrect Mini Map rows")
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 (slot-value this 'f_logUtil) (slot-value _commonStrings 'f_EXCEPTION) this (slot-value _commonStrings 'f_CONSTRUCTOR))
            (JR.throw (JR.newException "Exception" _error))))))
  this)

    
(unless (fboundp 'jm_getRaceTrackInfo_0) (defgeneric jm_getRaceTrackInfo_0 (this)))
(defmethod jm_getRaceTrackInfo_0 ((this BaseRaceTrackGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_raceTrackInfo)))))

    
(unless (fboundp 'jm_setRaceTrackInfo_1) (defgeneric jm_setRaceTrackInfo_1 (this p1)))
(defmethod jm_setRaceTrackInfo_1 ((this BaseRaceTrackGeographicMap) _aRaceTrackInfo)
  (declare (ignorable this _aRaceTrackInfo))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_raceTrackInfo) _aRaceTrackInfo))))

    
(unless (fboundp 'jm_setMiniBasicGeographicMap_1) (defgeneric jm_setMiniBasicGeographicMap_1 (this p1)))
(defmethod jm_setMiniBasicGeographicMap_1 ((this BaseRaceTrackGeographicMap) _miniBasicGeographicMap)
  (declare (ignorable this _miniBasicGeographicMap))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_miniGeographicMap) _miniBasicGeographicMap))))

    
(unless (fboundp 'jm_getMiniBasicGeographicMap_0) (defgeneric jm_getMiniBasicGeographicMap_0 (this)))
(defmethod jm_getMiniBasicGeographicMap_0 ((this BaseRaceTrackGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_miniGeographicMap)))))

    
(unless (fboundp 'jm_getRaceTrackData_0) (defgeneric jm_getRaceTrackData_0 (this)))
(defmethod jm_getRaceTrackData_0 ((this BaseRaceTrackGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_raceTrackData)))))

    
(unless (fboundp 'jm_setRaceTrackData_1) (defgeneric jm_setRaceTrackData_1 (this p1)))
(defmethod jm_setRaceTrackData_1 ((this BaseRaceTrackGeographicMap) _raceTrackData)
  (declare (ignorable this _raceTrackData))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_raceTrackData) _raceTrackData))))

    
(unless (fboundp 'jm_getId_0) (defgeneric jm_getId_0 (this)))
(defmethod jm_getId_0 ((this BaseRaceTrackGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (call-next-method this)))))

    
(unless (fboundp 'jm_getName_0) (defgeneric jm_getName_0 (this)))
(defmethod jm_getName_0 ((this BaseRaceTrackGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (call-next-method this)))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this BaseRaceTrackGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (call-next-method this))))

    
(unless (fboundp 'jm_getAllBinaryTiledLayer_0) (defgeneric jm_getAllBinaryTiledLayer_0 (this)))
(defmethod jm_getAllBinaryTiledLayer_0 ((this BaseRaceTrackGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (call-next-method this)))))

    
(unless (fboundp 'jm_getCellTypeFromMapCellTypeInt_1) (defgeneric jm_getCellTypeFromMapCellTypeInt_1 (this p1)))
(defmethod jm_getCellTypeFromMapCellTypeInt_1 ((this BaseRaceTrackGeographicMap) _cellTypeId)
  (declare (ignorable this _cellTypeId))
  (let ()
    (block jreturn
        (return-from jreturn (call-next-method this _cellTypeId)))))

    
(unless (fboundp 'jm_getCellTypeAt_1) (defgeneric jm_getCellTypeAt_1 (this p1)))
(defmethod jm_getCellTypeAt_1 ((this BaseRaceTrackGeographicMap) _cellPosition)
  (declare (ignorable this _cellPosition))
  (let ()
    (block jreturn
        (return-from jreturn (call-next-method this _cellPosition)))))

    
(unless (fboundp 'jm_getForegroundBasicColor_0) (defgeneric jm_getForegroundBasicColor_0 (this)))
(defmethod jm_getForegroundBasicColor_0 ((this BaseRaceTrackGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (call-next-method this)))))

    
(unless (fboundp 'jm_getBackgroundBasicColor_0) (defgeneric jm_getBackgroundBasicColor_0 (this)))
(defmethod jm_getBackgroundBasicColor_0 ((this BaseRaceTrackGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (call-next-method this)))))
(JR.inheritStatics "BaseRaceTrackGeographicMap" "BasicGeographicMap")
(JR.inheritStatics "BaseRaceTrackGeographicMap" "RaceTrackGeographicMapInterface")


(JR.classPackage "BaseRaceTrackGeographicMap" "org.allbinary.media.graphics.geography.map.racetrack")

