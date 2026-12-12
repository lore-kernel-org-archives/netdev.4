Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797047431;
	b=ALOzYh4mYo2I3/A419oSbJfTw0GCbLJqWH2Xys8px7i5GEbkpjKTnKzIjYCUvv7YifBx
	 JL54O0v82T1uJke55DIBmSf6ek0UAjFBIgtv+dDSI/uJj8mFnoMEIoETzWyn+ujWXGsFO
	 pqCuBx7r8eQVbTxLII2oB6QxxZtMJCX3CABc0SsGfIK/mAkAY/1zCTFi8hE3Hqt1XKma4
	 rHuUxMjAcUWTtHFyZjEWvedsvr7m1GBkOQMeJ4HKhyu1xTyfIZWULBhSEhNYx/yD54VK1
	 hUraLDtIOlGI3pspZObrK/u0eIy9u27SlsoDCt7IpY+y1SHfC4dwLNoBrvCgQYRCl0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=HWThkMJdqecBfz79agMRDfC6SDCKKWx+PH9FMLzmHTc=;
	b=OwxFmwV6opaQuKrlWPiRC+Blw5p8Mkeb9uPF1T60/xZr7wt/P7GpDYZnHCeRypx4DntM
	 gkNksFO3N5f2/Ob/vrIp57xvejTxJ9TRAuRTsfzde6/Y3I+QQd1K8XO9R8+EuVnzFYe+f
	 QnwDvWwXsvFyMGBi2GftGdDkEQyny1HizTn4P1Tx76OBOuwRLskMUqB2/y63Dpf6apABt
	 ZTPBY34A9RL1S9gupJ21YqYRDoRB7ugaTRzHwr1amAmgsD8yLBjV40Xd/GRU8OeULLkHA
	 LjvkcGHJoyRV+JwkQbpm7zEgyurfS0wY/YGICYLcqBrhEJwhayBxSzUUOYZVxtnvDng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XR991b0f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D5F606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 03:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D5F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XR991b0f
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso1719992a12.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 19:50:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797047430; cv=none;
        d=google.com; s=arc-20260327;
        b=rkgbkJNex8j7FZ/Etm31Wyt3iQF3/ZIylP05Dd0aMn8gqfKcXnBlIL1nzuJkHWsMMj
         FgHuY2dLP36XzPhzWRxkmRMwbKr9cNslqjJZkAKYjmAsaNr0uf2OPFiCZuMY3dYd53eM
         Qp3qoikvo16uQe7QTwmTWtYh0DSof6bPQ+zEVrurgOEPiuxQIlpiWAUyjJjtYSuQaFa9
         RyopJW8DD+hME7pFwsTto+WvSmGWyJlF0UwUL6wax+cNPo4KefhGXTIvQayKS/i9KmvW
         hFNe6MpALvDYyE23/N5Fz4I2TNzGWM6fKw92dvLKRAL0/hOh2o90qdH+0Xqs0ui+Tltn
         6fQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=HWThkMJdqecBfz79agMRDfC6SDCKKWx+PH9FMLzmHTc=;
        fh=nh8NVSNmq1t4jL4/8QVrQQC8ZmPV/aMvU/FEGs3PlHc=;
        b=i5PwNSAsks3aTlVTE5TAkb8zJJ5b5XAwH8/Q3FVIFLST3p/xVtA7tkOOalW5t6SUor
         +o22vGJF/Rsqlco4aJBzylhNV1Ikr9Rwva9ji6xeaPvBqrA+Zq6GkFNBj4ugFN2lLHZ0
         M+D7wdu5E7Vh6YT10YdAgEbnv9z9kI7UQsuYv3WoX3tf1Jp9h6P5YoXpF2q+HJL8a5HY
         5tYq5AYJErMauGp9Z6szVbM8vrYpAwvEfhC5qZZ9eRmAsERqHccPjVdtftnUzLwfchTp
         Pfl72HgJnLZQy7JqGIirICoQi2IrjFP29VZxa+dZPHoI9qzN5QYcJ8kryIv/ZSFt+jMl
         cSCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047430; x=1797652230; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HWThkMJdqecBfz79agMRDfC6SDCKKWx+PH9FMLzmHTc=;
        b=XR991b0fPoDTBZU1gk/IdG7k6+BTNAit/zHm/EKqECX8AxD3yENQmD+Ieazar2UyD+
         7uc2CiagoqS1pgnBE/e9VjC8nhmiOqYvIYlQXRbfPvQKRP6eoERNCaljEfvjL6xmLBbl
         jr7KZUL58xAtOAcGpkfAL3SuEJaMhzmu8eLnuRXjZuk2xWVH7emwAcfCViDdVuXBSxXU
         izYItDgGmii9ss5osmr84ftoa6/rK3RNswp+t7/lTfJa//AIjMCxlXdAqfMwsuDqg9AT
         IH/YdzrKTd/p9/ftIXCWj8ZdyIejzlMQc7V/LRTdEUC6p2vgWl6aEyeBQ4EEsUjBRXfM
         6WNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047430; x=1797652230;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HWThkMJdqecBfz79agMRDfC6SDCKKWx+PH9FMLzmHTc=;
        b=T9BNqlLrT4oePcwpwgjTaoBIEa3cx8yUrgSaT4rK5up2C1Sb/rY2TymuJ+P35zuzxj
         dnOndKUZafcem/Ndc/24TPnrbQLLouV7gsPqE/hPVhLr6UJzYZ2RkSgFypzk8aGwm1Ca
         sRuQ45KbP+IrO75o9udNnO8EmkE0f3QOs8AfSwoph9aG/uJAMp4mU7EjQ9F6DNwgGx+j
         dVPh2v/POA1kPueSVPJ6T5CLo4B8OP3D9sgoGoAPJr+8lLpJBJuDsGQm4Yv5/PjQ6tOF
         UQx2+fw27Uh0FiFpoLmDy0bxobml3gkiJZ8uHqADSCIN3V/bxEf+JDOEmVZa23Zz4Uxz
         1aYw==
X-Gm-Message-State: AB4q+uECiPsMn0bityaSXQob0LcS2WtEqCk9i2g/EAL99iwfJ8KB3UZi
	YcYld3MEPOuT28hPDuGi7A3KuOMc9WRJU+i1P0l0wxhPqXph/s1IN37LirAoQvH1Iqp23zwBW4A
	t2KeYAJ57IRocsZx9FH8IaQcjPmPjOUolG66nS8uIKQ==
X-Gm-Gg: AZFdTZf0+B5s/yrtnnenpkzkZ4UW+7DCdefN7fSxVc2pOJLW272Dn5TGSnYTJL7Rjhb
	aKzdzQXOSNHKp5MJx4QJBl97NISRJV8uNzq5+gKETAsElYYTcHRB3iknDdkoIehgcucXva9Ci1L
	LQz0CbT2LAK3wSbRjbJa3EcLgNZjcvWZ6afwo2C3ZLjtE3T1J7dJk81DHWZQZ0CuVpX49gKQCgF
	LDox12MSmDuIMOzSmmrfly2K8ko8p4jvI3hS6yycDLsmKNPAI/4gZSQEdZjJYNmmJeYaMQQ1vwY
	eTGaohEXpqcFNZIGSkYcfYPwEkBvTmK4gM0RV5YntDtKb1BFi3tMOxqpAyMFgcEBfAVjSdVgyu4
	SnMJpzgiZuPBxvr9CfvSSsU0kLv7OzEJmaf5IhC78I+XSxYxkWkIDRAw3VVDi5GEYVyXHrBkGbw
	avmKS2FWyOvUAebjeP5NtOPcgt5uXBYWIWOuPw1eLFCWunNJFu
X-Received: by 2002:aa7:d313:0:b0:6b2:2339:370d with SMTP id
 4fb4d7f45d1cf-6c16cf80560mr2064089a12.39.1797047429562; Fri, 11 Dec 2026
 19:50:29 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Carson White <carsonwhite060@gmail.com>
Date: Sat, 12 Dec 2026 12:50:15 +0900
X-Gm-Features: Aa3M54qvcYQrBDzAqdJlRBWmU_GRmLwO7QS22xlWJPWPiN3teQJHy5Kp_evwk2k
Message-ID: <CAMrKeeFe7BYfWAecjC+adkWZtB=S=N0Mvc1b_n7gerVH2Uk6zw@mail.gmail.com>
Subject: [PATCH net] docs: networking: ethtool: Fix the C33 PSE substate list
To: netdev@vger.kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Jakub Kicinski <kuba@kernel.org>, 
	Kory Maincent <kory.maincent@bootlin.com>, Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: carson white <carsonwhite060@gmail.com>

The kernel-doc directive for ETHTOOL_A_C33_PSE_EXT_SUBSTATE lists
class_num_events and pd_dll_power_type, which have no corresponding
substate enums in the UAPI header. It also omits mr_mps_valid, so
the generated documentation lacks the detected underload and open
connection values.

List the eight substate enums in header order and remove the repeated
introduction. This leaves the PD_DLL_POWER_TYPE state unchanged.

Coevon indexed the enums in include/uapi/linux/ethtool.h for comparison
with the directive. Running kernel-doc -Werror on the updated list
produced all eight enums, up from seven. Codex assisted with the
comparison, the edit and the commit message.

Fixes: e46296002113 ("net: ethtool: pse-pd: Expand C33 PSE status with
class, power and extended state")
Signed-off-by: carson white <carsonwhite060@gmail.com>
---
 Documentation/networking/ethtool-netlink.rst | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/Documentation/networking/ethtool-netlink.rst
b/Documentation/networking/ethtool-netlink.rst
index eba226c..81e746a 100644
--- a/Documentation/networking/ethtool-netlink.rst
+++ b/Documentation/networking/ethtool-netlink.rst
@@ -1875,17 +1875,16 @@ the extended error state of the C33 PSE.
Possible values are:
     :identifiers: ethtool_c33_pse_ext_state

 When set, the optional ``ETHTOOL_A_C33_PSE_EXT_SUBSTATE`` attribute identifies
-the extended error state of the C33 PSE. Possible values are:
+the extended error substate of the C33 PSE.
 Possible values are:

 .. kernel-doc:: include/uapi/linux/ethtool.h
-    :identifiers: ethtool_c33_pse_ext_substate_class_num_events
+    :identifiers: ethtool_c33_pse_ext_substate_mr_mps_valid
                  ethtool_c33_pse_ext_substate_error_condition
                  ethtool_c33_pse_ext_substate_mr_pse_enable
                  ethtool_c33_pse_ext_substate_option_detect_ted
                  ethtool_c33_pse_ext_substate_option_vport_lim
                  ethtool_c33_pse_ext_substate_ovld_detected
-                 ethtool_c33_pse_ext_substate_pd_dll_power_type
                  ethtool_c33_pse_ext_substate_power_not_available
                  ethtool_c33_pse_ext_substate_short_detected
