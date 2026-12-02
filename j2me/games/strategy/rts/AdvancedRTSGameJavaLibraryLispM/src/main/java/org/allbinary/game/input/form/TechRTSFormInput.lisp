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

(defclass TechRTSFormInput (RTSFormInput)
  ((f_EVENT :initform nil)
   (f_noMoneyGameNotificationEvent :initform nil)))

    
(defun TechRTSFormInput.jnew_1 (_groupInterface)
  (declare (ignorable _groupInterface))
  (let ((this (make-instance 'TechRTSFormInput)))
    (TechRTSFormInput.jinit_1 this _groupInterface)
    this))

(defun TechRTSFormInput.jinit_1 (this _groupInterface)
  (declare (ignorable this _groupInterface))
  (let (_basicColorFactory)
  (declare (ignorable _basicColorFactory))
    (block jreturn
        (progn (JR.superInit "RTSFormInput" 1 this _groupInterface)
    (setf (slot-value this 'f_EVENT) (AllBinaryEventObject.jnew_1 this))
     nil)
        (setf _basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (setf (slot-value this 'f_noMoneyGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_NO_MONEY) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 2) (slot-value _basicColorFactory 'f_WHITE) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(defmethod jm_setAllBinaryGameLayerManager_1 ((this TechRTSFormInput) _allBinaryGameLayerManager)
  (declare (ignorable this _allBinaryGameLayerManager))
  (let (_geographicMapCompositeInterface _geographicMapInterface)
  (declare (ignorable _geographicMapCompositeInterface _geographicMapInterface))
    (block jreturn
        (call-next-method this _allBinaryGameLayerManager)
        (setf _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
        (jm_setBasicColorP_1 (slot-value this 'f_noMoneyGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface)))))

    
(unless (fboundp 'jm_processGameSpecific_5) (defgeneric jm_processGameSpecific_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_processGameSpecific_5 ((this TechRTSFormInput) _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _itemIndex)
  (declare (ignorable this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _itemIndex))
  (let (_commonStrings _stringMaker _technologyRTSInterfaceImageItem _rtsInterface _cost _capital)
  (declare (ignorable _commonStrings _stringMaker _technologyRTSInterfaceImageItem _rtsInterface _cost _capital))
    (block jreturn
        (jm_process_1 this _layerManager)
        (setf _commonStrings (CommonStrings.jm_getInstance_0))
        (setf _stringMaker (StringMaker.jnew_0))
        (setf _technologyRTSInterfaceImageItem _item)
        (setf _rtsInterface (jm_getRtsInterface_0 _technologyRTSInterfaceImageItem))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_appendboolean_1 (jm_append_1 _stringMaker "isUpgradeable: ") (jm_isUpgradeable_0 _rtsInterface))) this (slot-value _commonStrings 'f_PROCESS))
        (if (jm_isUpgradeable_0 _rtsInterface)
            (progn
            (setf _cost (jm_getUpgradeCost_0 _rtsInterface))
            (setf _capital (jm_getCapital_0 _rtsPlayerLayerInterface))
            (jm_delete_2 _stringMaker 0 (jm_length_0 _stringMaker))
            (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 _stringMaker _cost) "<=") (jm_getTotalMoney_0 _capital))) this (slot-value _commonStrings 'f_PROCESS))
            (if (<= _cost (jm_getTotalMoney_0 _capital))
                (progn
                (jm_add_1 _rtsPlayerLayerInterface (BuildingSound.jm_getInstance_0))
                (jm_removeMoney_1 _capital _cost)
                (jm_upgrade_0 _rtsInterface)
                (jm_update_0 _technologyRTSInterfaceImageItem)
                (jm_fireEvent_1 (TechEventHandler.jm_getInstance_0) (slot-value this 'f_EVENT)))
                (progn
                (jm_add_1 _rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
                (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 _rtsPlayerLayerInterface))
                    (progn
                    (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_noMoneyGameNotificationEvent)))))))))))
(JR.inheritStatics "TechRTSFormInput" "RTSFormInput")


(JR.classPackage "TechRTSFormInput" "org.allbinary.game.input.form")

