;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2007 AllBinary 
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
;;;; package org.allbinary.input.motion.button

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass UpgradeDowngradeTouchButtonsBuilder (BaseTouchInput)
  ((f_logUtil :initform nil)))

(defun UpgradeDowngradeTouchButtonsBuilder.jnew_0 ()
  (let ((this (make-instance 'UpgradeDowngradeTouchButtonsBuilder)))
    (UpgradeDowngradeTouchButtonsBuilder.jinit_0 this)
    this))

(defun UpgradeDowngradeTouchButtonsBuilder.jinit_0 (this)
  (JR.superInit "BaseTouchInput" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_getList_0) (defgeneric jm_getList_0 (this)))
(defmethod jm_getList_0 ((this UpgradeDowngradeTouchButtonsBuilder))
  (declare (ignorable this))
  (let (_list _touchButtonLocationHelper _cellPositionFactory _basicTouchButtonCellPositionFactory _commonButtons _UP _DOWN)
  (declare (ignorable _list _touchButtonLocationHelper _cellPositionFactory _basicTouchButtonCellPositionFactory _commonButtons _UP _DOWN))
    (block jreturn
        (handler-case (progn
            (jm_putF_3 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_START) this (slot-value (slot-value this 'f_commonStrings) 'f_CONSTRUCTOR))
            (setf _list (BasicArrayListD.jnew_0))
            (setf _touchButtonLocationHelper (TouchButtonLocationHelper.jnew_0))
            (setf _cellPositionFactory (CellPositionFactory.jm_getInstance_0))
            (setf _basicTouchButtonCellPositionFactory (BasicTouchButtonCellPositionFactory.jnew_0))
            (if (and (not (eq (slot-value _basicTouchButtonCellPositionFactory 'f_SECOND_FROM_TOP_LEFT) (slot-value _cellPositionFactory 'f_NONE))) (not (eq (slot-value _basicTouchButtonCellPositionFactory 'f_SECOND_FROM_TOP_RIGHT) (slot-value _cellPositionFactory 'f_NONE))))
                (progn
                (setf _commonButtons (CommonButtons.jm_getInstance_0))
                (setf _UP (TouchButton.jm_createButton_6 (slot-value (BasicTouchInputFactory.jm_getInstance_0) 'f_SPECIAL_BUTTON_TWO) (TouchButtonUpgradeResource.jm_getInstance_0) (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_SECOND_FROM_TOP_LEFT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
                (setf _DOWN (TouchButton.jm_createButton_6 (slot-value (BasicTouchInputFactory.jm_getInstance_0) 'f_SPECIAL_BUTTON_ONE) (TouchButtonDowngradeResource.jm_getInstance_0) (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_SECOND_FROM_TOP_RIGHT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
                (jm_add_1 _list _UP)
                (jm_add_1 _list _DOWN)))
            (return-from jreturn _list))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (slot-value this 'f_commonStrings) 'f_CONSTRUCTOR) _e)
            (return-from jreturn (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))))))))
(JR.inheritStatics "UpgradeDowngradeTouchButtonsBuilder" "BaseTouchInput")


(JR.classPackage "UpgradeDowngradeTouchButtonsBuilder" "org.allbinary.input.motion.button")

