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
;;;; package org.allbinary.graphics.opengles

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass OpenGLESStrings (JObject)
  ())

(defun OpenGLESStrings.jnew_0 ()
  (let ((this (make-instance 'OpenGLESStrings)))
    (OpenGLESStrings.jinit_0 this)
    this))

(defun OpenGLESStrings.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_set_1) (defgeneric jm_set_1 (this p1)))
(defmethod jm_set_1 ((this OpenGLESStrings) _gl)
  (declare (ignorable this _gl))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_initFont_3) (defgeneric jm_initFont_3 (this p1 p2 p3)))
(defmethod jm_initFont_3 ((this OpenGLESStrings) _gl _width _height)
  (declare (ignorable this _gl _width _height))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_update_3) (defgeneric jm_update_3 (this p1 p2 p3)))
(defmethod jm_update_3 ((this OpenGLESStrings) _gl _width _height)
  (declare (ignorable this _gl _width _height))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_drawChar_6) (defgeneric jm_drawChar_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_drawChar_6 ((this OpenGLESStrings) _gl _graphics _character _x _y _anchor)
  (declare (ignorable this _gl _graphics _character _x _y _anchor))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_drawChars_8) (defgeneric jm_drawChars_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(defmethod jm_drawChars_8 ((this OpenGLESStrings) _gl _graphics _data _offset _length _x _y _anchor)
  (declare (ignorable this _gl _graphics _data _offset _length _x _y _anchor))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_drawString_6) (defgeneric jm_drawString_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_drawString_6 ((this OpenGLESStrings) _gl _graphics _string _x _y _anchor)
  (declare (ignorable this _gl _graphics _string _x _y _anchor))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_drawSubstring_8) (defgeneric jm_drawSubstring_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(defmethod jm_drawSubstring_8 ((this OpenGLESStrings) _gl _graphics _string _offset _len _x _y _anchor)
  (declare (ignorable this _gl _graphics _string _offset _len _x _y _anchor))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_charWidth_1) (defgeneric jm_charWidth_1 (this p1)))
(defmethod jm_charWidth_1 ((this OpenGLESStrings) _ch)
  (declare (ignorable this _ch))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_charsWidth_3) (defgeneric jm_charsWidth_3 (this p1 p2 p3)))
(defmethod jm_charsWidth_3 ((this OpenGLESStrings) _ch _offset _length)
  (declare (ignorable this _ch _offset _length))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_stringWidth_1) (defgeneric jm_stringWidth_1 (this p1)))
(defmethod jm_stringWidth_1 ((this OpenGLESStrings) _string)
  (declare (ignorable this _string))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_stringWidth_3) (defgeneric jm_stringWidth_3 (this p1 p2 p3)))
(defmethod jm_stringWidth_3 ((this OpenGLESStrings) _string _offset _len)
  (declare (ignorable this _string _offset _len))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "OpenGLESStrings" "org.allbinary.graphics.opengles")

