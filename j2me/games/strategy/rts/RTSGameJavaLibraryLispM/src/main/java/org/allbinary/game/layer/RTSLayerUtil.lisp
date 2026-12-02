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

(defclass RTSLayerUtil (JObject)
  ((f_logUtil :initform nil)
   (f_groupCommonFactory :initform nil)
   (f_MAX_RELOAD_TIME :initform 0)))

(defvar RTSLayerUtil.jcell_instance :jnone)
(defun RTSLayerUtil.jstatic_instance ()
  (when (eq RTSLayerUtil.jcell_instance :jnone) (setf RTSLayerUtil.jcell_instance (RTSLayerUtil.jnew_0)))
  RTSLayerUtil.jcell_instance)
(defun (setf RTSLayerUtil.jstatic_instance) (value) (setf RTSLayerUtil.jcell_instance value))

(defun RTSLayerUtil.jnew_0 ()
  (let ((this (make-instance 'RTSLayerUtil)))
    (RTSLayerUtil.jinit_0 this)
    this))

(defun RTSLayerUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_groupCommonFactory) (GroupCommonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_MAX_RELOAD_TIME) (JR.ldiv (Integer.jstatic_MAX_VALUE) 100000))
  this)

    
(defun RTSLayerUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (RTSLayerUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_createWeaponProperties_3) (defgeneric jm_createWeaponProperties_3 (this p1 p2 p3)))
(defmethod jm_createWeaponProperties_3 ((this RTSLayerUtil) _weaponProperties _currentLevel _lastLevel)
  (declare (ignorable this _weaponProperties _currentLevel _lastLevel))
  (let (_reloadTime _newWeaponProperties)
  (declare (ignorable _reloadTime _newWeaponProperties))
    (block jreturn
        (setf _reloadTime (jm_getReloadTime_0 _weaponProperties))
        (if (> _lastLevel _currentLevel)
            (progn
            (setf _reloadTime (JR.i64 (+ _reloadTime 50))))
            (if (< _lastLevel _currentLevel)
            (progn
            (setf _reloadTime (JR.i64 (- _reloadTime 50))))))
        (setf _newWeaponProperties (WeaponProperties.jnew_5 _reloadTime (jm_getTargetingTime_0 _weaponProperties) (jm_getUnscaled_0 (jm_getSpeed_0 _weaponProperties)) (JR.i32 (* (JR.idiv (jm_getDamage_0 _weaponProperties) _lastLevel) _currentLevel)) (jm_getDissipation_0 _weaponProperties)))
        (return-from jreturn _newWeaponProperties))))

    
(unless (fboundp 'jm_downgrade_1) (defgeneric jm_downgrade_1 (this p1)))
(defmethod jm_downgrade_1 ((this RTSLayerUtil) _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let (_partInterfaceArray _size _partInterface _index)
  (declare (ignorable _partInterfaceArray _size _partInterface _index))
    (block jreturn
        (jm_setLevel_1 _rtsLayer (JR.i32 (- (jm_getLevel_0 _rtsLayer) 1)))
        (setf _partInterfaceArray (jm_getPartInterfaceArray_0 _rtsLayer))
        (setf _size (length _partInterfaceArray))
        (setf _partInterface nil)
        (progn
            (setf _index _size)
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (setf _partInterface (aref _partInterfaceArray _index))
            (jm_setWeaponProperties_1 _partInterface (jm_createWeaponProperties_3 this (jm_getWeaponProperties_0 _partInterface) (jm_getLevel_0 _rtsLayer) (JR.i32 (+ (jm_getLevel_0 _rtsLayer) 1))))))))
        (jm_select_0 _rtsLayer))))

    
(unless (fboundp 'jm_upgrade_1) (defgeneric jm_upgrade_1 (this p1)))
(defmethod jm_upgrade_1 ((this RTSLayerUtil) _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let (_partInterfaceArray _size _partInterface _index)
  (declare (ignorable _partInterfaceArray _size _partInterface _index))
    (block jreturn
        (jm_setLevel_1 _rtsLayer (JR.i32 (+ (jm_getLevel_0 _rtsLayer) 1)))
        (setf _partInterfaceArray (jm_getPartInterfaceArray_0 _rtsLayer))
        (setf _size (length _partInterfaceArray))
        (setf _partInterface nil)
        (progn
            (setf _index _size)
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (setf _partInterface (aref _partInterfaceArray _index))
            (jm_setWeaponProperties_1 _partInterface (jm_createWeaponProperties_3 this (jm_getWeaponProperties_0 _partInterface) (jm_getLevel_0 _rtsLayer) (JR.i32 (- (jm_getLevel_0 _rtsLayer) 1))))))))
        (jm_select_0 _rtsLayer))))

    
(unless (fboundp 'jm_getCostExponential_1) (defgeneric jm_getCostExponential_1 (this p1)))
(defmethod jm_getCostExponential_1 ((this RTSLayerUtil) _cost)
  (declare (ignorable this _cost))
  (let ()
    (block jreturn
        (return-from jreturn (JR.ldiv (JR.i64 (* (JR.i64 (* _cost _cost)) _cost)) (JR.i64 (* _cost 1000)))))))

    
(unless (fboundp 'jm_getWeaponPropertiesCost_1) (defgeneric jm_getWeaponPropertiesCost_1 (this p1)))
(defmethod jm_getWeaponPropertiesCost_1 ((this RTSLayerUtil) _weaponProperties)
  (declare (ignorable this _weaponProperties))
  (let (_cost)
  (declare (ignorable _cost))
    (block jreturn
        (setf _cost (JR.i32 (+ (JR.i32 (+ (jm_getDamage_0 _weaponProperties) (jm_getRange_0 _weaponProperties))) (ash (JR.ldiv (slot-value this 'f_MAX_RELOAD_TIME) (jm_getReloadTime_0 _weaponProperties)) (- (logand 1 31))))))
        (setf _cost (jm_getCostExponential_1 this _cost))
        (return-from jreturn (JR.i32 _cost)))))

    
(unless (fboundp 'jm_getCost_1) (defgeneric jm_getCost_1 (this p1)))
(defmethod jm_getCost_1 ((this RTSLayerUtil) _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let (_total _partInterfaceArray _size _partInterface _weaponProperties _index)
  (declare (ignorable _total _partInterfaceArray _size _partInterface _weaponProperties _index))
    (block jreturn
        (setf _total 0)
        (setf _partInterfaceArray (jm_getPartInterfaceArray_0 _rtsLayer))
        (setf _size (length _partInterfaceArray))
        (setf _partInterface nil)
        (setf _weaponProperties nil)
        (progn
            (setf _index (JR.i32 (- _size 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _partInterface (aref _partInterfaceArray _index))
            (setf _weaponProperties (jm_getWeaponProperties_0 _partInterface))
            (setf _total (JR.i32 (+ _total (jm_getWeaponPropertiesCost_1 this _weaponProperties)))))
                (setf _index (JR.i32 (- _index 1))))))
        (return-from jreturn _total))))

    
(unless (fboundp 'jm_getDowngradeCost_1) (defgeneric jm_getDowngradeCost_1 (this p1)))
(defmethod jm_getDowngradeCost_1 ((this RTSLayerUtil) _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let (_partInterfaceArray _size _downgradeCost _partInterface _weaponProperties _downgradeWeaponCost _currentWeaponCost _index)
  (declare (ignorable _partInterfaceArray _size _downgradeCost _partInterface _weaponProperties _downgradeWeaponCost _currentWeaponCost _index))
    (block jreturn
        (setf _partInterfaceArray (jm_getPartInterfaceArray_0 _rtsLayer))
        (setf _size (length _partInterfaceArray))
        (setf _downgradeCost 0)
        (setf _partInterface nil)
        (setf _weaponProperties nil)
        (setf _downgradeWeaponCost 0)
        (setf _currentWeaponCost 0)
        (progn
            (setf _index (JR.i32 (- _size 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _partInterface (aref _partInterfaceArray _index))
            (setf _weaponProperties (jm_getWeaponProperties_0 _partInterface))
            (setf _downgradeWeaponCost (jm_getWeaponPropertiesCost_1 this (jm_createWeaponProperties_3 this _weaponProperties (JR.i32 (- (jm_getLevel_0 _rtsLayer) 1)) (jm_getLevel_0 _rtsLayer))))
            (setf _currentWeaponCost (jm_getWeaponPropertiesCost_1 this _weaponProperties))
            (setf _downgradeCost (JR.i32 (+ _downgradeCost (JR.i32 (- _currentWeaponCost _downgradeWeaponCost))))))
                (setf _index (JR.i32 (- _index 1))))))
        (setf _downgradeCost (JR.idiv (JR.i32 (* _downgradeCost 9)) 10))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Total Cost: ") _downgradeCost)) this "getDowngradeCost")
        (return-from jreturn _downgradeCost))))

    
(unless (fboundp 'jm_getUpgradeCost_1) (defgeneric jm_getUpgradeCost_1 (this p1)))
(defmethod jm_getUpgradeCost_1 ((this RTSLayerUtil) _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let (_upgradeCost _partInterfaceArray _size _partInterface _weaponProperties _upgradedWeaponCost _currentWeaponCost _index)
  (declare (ignorable _upgradeCost _partInterfaceArray _size _partInterface _weaponProperties _upgradedWeaponCost _currentWeaponCost _index))
    (block jreturn
        (setf _upgradeCost 0)
        (setf _partInterfaceArray (jm_getPartInterfaceArray_0 _rtsLayer))
        (setf _size (length _partInterfaceArray))
        (setf _partInterface nil)
        (setf _weaponProperties nil)
        (setf _upgradedWeaponCost 0)
        (setf _currentWeaponCost 0)
        (progn
            (setf _index (JR.i32 (- _size 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _partInterface (aref _partInterfaceArray _index))
            (setf _weaponProperties (jm_getWeaponProperties_0 _partInterface))
            (setf _upgradedWeaponCost (jm_getWeaponPropertiesCost_1 this (jm_createWeaponProperties_3 this _weaponProperties (JR.i32 (+ (jm_getLevel_0 _rtsLayer) 1)) (jm_getLevel_0 _rtsLayer))))
            (setf _currentWeaponCost (jm_getWeaponPropertiesCost_1 this _weaponProperties))
            (setf _upgradeCost (JR.i32 (+ _upgradeCost (JR.i32 (- _upgradedWeaponCost _currentWeaponCost))))))
                (setf _index (JR.i32 (- _index 1))))))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Total Cost: ") _upgradeCost)) this "getUpgradeCost")
        (return-from jreturn _upgradeCost))))

    
(unless (fboundp 'jm_destroyAndClear_1) (defgeneric jm_destroyAndClear_1 (this p1)))
(defmethod jm_destroyAndClear_1 ((this RTSLayerUtil) _list)
  (declare (ignorable this _list))
  (let (_rtsLayer _index)
  (declare (ignorable _rtsLayer _index))
    (block jreturn
        (setf _rtsLayer nil)
        (progn
            (setf _index (JR.i32 (- (jm_size_0 _list) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _rtsLayer (jm_get_1 _list _index))
            (jm_setDestroyed_1 _rtsLayer t))
                (setf _index (JR.i32 (- _index 1))))))
        (jm_clear_0 _list))))

    
(unless (fboundp 'jm_createFakeRTSLayerHashtable_1) (defgeneric jm_createFakeRTSLayerHashtable_1 (this p1)))
(defmethod jm_createFakeRTSLayerHashtable_1 ((this RTSLayerUtil) _baseRaceTrackGeographicMap)
  (declare (ignorable this _baseRaceTrackGeographicMap))
  (let (_hashtable _layerManager)
  (declare (ignorable _hashtable _layerManager))
    (block jreturn
        (setf _hashtable (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
        (setf _layerManager (FakeLayerManager.jnew_1 (GameInfo.jstatic_NONE)))
        (jm_setGeographicMapInterface_1 _layerManager (vector _baseRaceTrackGeographicMap))
        (jm_put_2 _hashtable (AllBinaryGameLayerManager.jstatic_ID) _layerManager)
        (jm_put_2 _hashtable (slot-value (DirectionFactory.jm_getInstance_0) 'f_NAME) (slot-value (DirectionFactory.jm_getInstance_0) 'f_LEFT))
        (jm_put_2 _hashtable (slot-value (slot-value this 'f_groupCommonFactory) 'f_ID) (slot-value (BasicGroupFactory.jm_getInstance_0) 'f_NONE_ARRAY))
        (return-from jreturn _hashtable))))


(JR.classPackage "RTSLayerUtil" "org.allbinary.game.layer")

