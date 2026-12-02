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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass AdvancedRTSLayerFormFactory (RTSLayerFormFactory)
  ((f_logUtil :initform nil)
   (f_scrollSelectionForm :initform nil)))

    
(defun AdvancedRTSLayerFormFactory.jnew_2 (_label _itemArrayFactoryInterface)
  (declare (ignorable _label _itemArrayFactoryInterface))
  (let ((this (make-instance 'AdvancedRTSLayerFormFactory)))
    (AdvancedRTSLayerFormFactory.jinit_2 this _label _itemArrayFactoryInterface)
    this))

(defun AdvancedRTSLayerFormFactory.jinit_2 (this _label _itemArrayFactoryInterface)
  (declare (ignorable this _label _itemArrayFactoryInterface))
  (JR.superInit "RTSLayerFormFactory" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let (_scrollSelectionForm _items _commonStrings)
  (declare (ignorable _scrollSelectionForm _items _commonStrings))
    (block jreturn
        (setf _scrollSelectionForm (ScrollSelectionForm.jm_getNullScrollSelectionForm_0))
        (handler-case (progn
            (setf _items (jm_getItems_0 _itemArrayFactoryInterface))
            (setf _scrollSelectionForm (RTSScrollSelectionFormFactory.jm_getInstance_2 _label _items)))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value _commonStrings 'f_EXCEPTION) this (slot-value _commonStrings 'f_CONSTRUCTOR) _e))))
        (setf (slot-value this 'f_scrollSelectionForm) _scrollSelectionForm)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (defgeneric jm_getInstance_1 (this p1)))
(defmethod jm_getInstance_1 ((this AdvancedRTSLayerFormFactory) _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_scrollSelectionForm)))))
(JR.inheritStatics "AdvancedRTSLayerFormFactory" "RTSLayerFormFactory")


(JR.classPackage "AdvancedRTSLayerFormFactory" "org.allbinary.game.layer")

