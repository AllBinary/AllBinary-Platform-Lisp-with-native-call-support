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

(defclass EndLevelTouchButtonsBuilder (TouchButtonsListBuilder)
  ((f_logUtil :initform nil)))

(defun EndLevelTouchButtonsBuilder.jnew_0 ()
  (let ((this (make-instance 'EndLevelTouchButtonsBuilder)))
    (EndLevelTouchButtonsBuilder.jinit_0 this)
    this))

(defun EndLevelTouchButtonsBuilder.jinit_0 (this)
  (JR.superInit "TouchButtonsListBuilder" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_getList_0) (defgeneric jm_getList_0 (this)))
(defmethod jm_getList_0 ((this EndLevelTouchButtonsBuilder))
  (declare (ignorable this))
  (let (_list)
  (declare (ignorable _list))
    (block jreturn
        (handler-case (progn
            (jm_putF_3 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_START) this (slot-value (slot-value this 'f_commonStrings) 'f_CONSTRUCTOR))
            (setf _list (BasicArrayListD.jnew_0))
            (jm_addAllList_1 _list (jm_getList_0 (BasicTouchButtonsBuilder.jnew_0)))
            (jm_addAllList_1 _list (jm_getList_0 (BuildingScrollTouchButtonsBuilder.jnew_0)))
            (jm_addAllList_1 _list (jm_getList_0 (UpgradeDowngradeTouchButtonsBuilder.jnew_0)))
            (jm_addList_1 this _list)
            (return-from jreturn _list))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (slot-value this 'f_commonStrings) 'f_CONSTRUCTOR) _e)
            (return-from jreturn (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))))))))
(JR.inheritStatics "EndLevelTouchButtonsBuilder" "TouchButtonsListBuilder")


(JR.classPackage "EndLevelTouchButtonsBuilder" "org.allbinary.input.motion.button")

