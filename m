Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321012;
	b=3Di8PksXWgBdVrNfWoTrt32utIcg4gUs/E0KZR2ZOrAJvMHamww3E7txErxw4ifl6F1L
	 JYYA7VLgGG4z63tg9qenp1lDzcGlKNfdlqo5+CjQhCGz5HAibK7yhscV+3gXdI7nD5fH7
	 EwBqcoz3OWsJPDTSJeOixPdO/uJdZxWIlNWnJGFabO7CfF9I/T2ybjvFe1biIBAIFqbd8
	 eYjkQHKcVSppI9y4oZYKxzVnYrl+MO5sl9CSItKPXkSy1HySJK4W+faVIv0dD7Uy3D+iq
	 tP1z1NUra2T+O1aIC58TNZEihis+xoKSOFP7p7gljq/p5BgaaqALrBjNofRcJ5/cC3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321012;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bU7RCHMA+smlRObWtcrDOjk2pD8+t+1+TewvYQAQGpY=;
	b=Cw+mmFrsb6qImsnEsgYxcet9lkENBTUS6txpAKYA/7O6SnG6t3ZXuKXPcnjtreIWqYCB
	 vmDEtwNbfC/6YMTkjMZHkh7Ro7KQpXk+nYZdsxLVt23G26GtHizbpR5AM4wxGZzqBZW1P
	 JEliVvKJY1yM3V1Rw4vj3sMtSzhZBgLU+wTE2kJoU664BnfzwUdbwJ9N/jn9iC+piIw3s
	 Hq0GN2pqd/UVV+IEUv7orTKtrd9Xro90NJk4aIcdbBkJ0pNz6obqobMvEfwiMgPWevGuy
	 hKuVi0ubRM9MyumU5NkUS/M39eC1r/KFSJewcTv4JSaeU19rd6l9Cnw4hgNy+csAusw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bHqyJ8Zz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1lWoCJp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DD6606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 07:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04DD6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bHqyJ8Zz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1lWoCJp
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GMHX3215734
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 07:50:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bU7RCHMA+smlRObWtcrDOj
	k2pD8+t+1+TewvYQAQGpY=; b=bHqyJ8Zz/s9lKas6k1WMockg36/9X4/Rug2wUG
	zg+WQ7O+dGC+//MAMVzve7CWH1wPVcgirJSKdeSb0ChKRjVakmLFx15dhcj0UW10
	xELRk6gwN9ojwsjrjv4z3b75sSv26dwGuQnZJTV3pUH+Sg4lfjbFy/GyrmC88tdr
	GKLR1TP9bUoo7JlkbHtVOWK9/ueZW7zDGLKwfmI4J7RDjOeDcKlumQeHeIAvOC2d
	NunPKFXqarXlR3OWRKOqAiLTMVBG22F81VNwrI6EL1PvQ0VCK2klORIRnQPuMcAs
	pK2+f0Dv68cob5wLKXhzU1En7LkAlH+Ue8R+f8o91WDOPbiQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gt0d7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 07:50:11 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92422c9f7fdso4405766d6.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 23:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797321010; x=1797925810; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bU7RCHMA+smlRObWtcrDOjk2pD8+t+1+TewvYQAQGpY=;
        b=Y1lWoCJpflas5h84Yep9j9/8bzxx2a9LAYfoiWPvwJo7Z8wnRWtszxfC7c5zave3E9
         b03/BJ+VbV6awPXMlbmlBmPw6SpJQjDSfqwFc2YXCcbA/Wn06M52Bjaa7vbL5cUezyfd
         qpdppgkobKjVhX0g/9M2t6BeMd7P/2t+QLX5/OZgNVYcwnNos8Cb7jeu9+MqUYomyDmB
         WXg9gI1piHRxGpPuNsYH5X1KSBHEeobofWD5vOwHGH4cruXoQeCS7/QmAavZdw5Uxb6g
         voseLIVlG0xNgGPsATdky7Fs3UkQtL0EFtHp1xa+RqgP8frrRMlaGElC3CuU24y2+vdL
         1nUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321010; x=1797925810;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bU7RCHMA+smlRObWtcrDOjk2pD8+t+1+TewvYQAQGpY=;
        b=DDIp+0fVREF7XmNBPnWPVw+0sqbTWYqMNmQbk09d82BTQtTosXbe9VuQf5nAFa13jW
         1j69nctf15pthfIKmwFwZS3TrIIhYsgZPP7Npm1/HiXOlWlstUkWitoXOloPIWI3Ce7/
         dNxWoB4t8ONi0oFkb7KucyawzhDZ5jMNutGKThufvjhEU5UQrggCmg3/uS0KDgnq3B5z
         YapCFf7IbUR7j4m2bmJ7hp1FD4IpdKI/JU3Enet9UvbOYaOCEXwJqQfRRIoOV89R/DwB
         umbwxdczjxOq5w/+Was4IJtLzCzCyTHybNqJqVGnaQqs3ibyFxsHghTH7durA9gvKEq6
         20OQ==
X-Forwarded-Encrypted: i=1; AL+hErFClwfVbxswM/YzxzVmtS6dKxo0w49el1TKyzVeEhv4u2rhwqAQ0+4Xd+dvBM01gdeC7SGz8Mc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MucMYsnL9eD2bu29S/wgwhnGCbT6UaUw0LDPJEWaaigadIPrW
	r/ACRafijn9xzGRnxg9c5/7gEdgp+DE2AnCciVN3XL+fFIjgqlYVDpxanHmJul2BpV/0/aFVwKI
	6Ea6nOhRDt8Q44WeYcJSQt6FxkO534zEKi8i03E128x7/88S80NHrh5yA/3U=
X-Gm-Gg: AZFdTZfNK/2xyeI35ThQszee2X30TK43zNQaXLrO1ltgP2/wKPu9mvfZHVwoaFcDO/g
	eUv0RhKZT4N/JFsiJXNQIpSawdNgOYErM6XnRAJNeZr2EXZQ9iFHlpQuLz+6+xGl7Ipw+bm0hxq
	nXLme4TKOg+Yrbc/hoEpCyIHhhCrhcwmIbDaYwSOcA7+qc9ei64/vW2DMRPdw0a38VFzcGDHRFZ
	jcqw6hLuF2NtxZXj5EyhTMloW6MfqaLdVUd+/20WXMG3PyfqYtEl9QvHGuQtP6Y+EnKRfca+g3h
	7vgUP4gP42HUpKzh3cMN/havdmo6cECLeyFBirOOSshbec0Rc5OIaLjFjJPZnxW6cez0egav76Y
	rVrvySwRe2wzZH4IkDiTiChCy27CWR6x8uqiigx/6939bT04qkyiCSAO+M52DEGBMCVLbihxPTd
	LEJ7MUezLDg4fhvpAWUNhRPfitj8IeXK8WIeeAO45hoCWqc/VA5hSZyDrgsPmYwl4Bh1sc/41M
X-Received: by 2002:a05:622b:28e:10b0:560:29f8:d8aa with SMTP id d75a77b69052e-56029f8dba5mr43829041cf.7.1797321010160;
        Mon, 14 Dec 2026 23:50:10 -0800 (PST)
X-Received: by 2002:a05:622b:28e:10b0:560:29f8:d8aa with SMTP id d75a77b69052e-56029f8dba5mr43828781cf.7.1797321009543;
        Mon, 14 Dec 2026 23:50:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040defdsm258037e87.63.2026.12.14.23.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:50:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:50:04 +0200
Subject: [PATCH] arm64: defconfig: enable the AX88179 USB Ethernet driver
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-defconfig-ax88179-v1-1-9c1a2dd16f32@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIACvxIGsC/yXMQQ6DIBBA0auYWZekQ6Jgr2K6QJih0wU2oMbEe
 HfRLt/i/x0KZaECr2aHTKsUmVIFPhrwH5ciKQnVoJ+6Q42tCsR+SixRuc1aNL1ybHQwHfbBM9T
 ul4llu5/D+++yjF/y8zWC4zgBsy7NNHUAAAA=
X-Change-ID: 20261215-defconfig-ax88179-af72d7619dcf
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: Birger Koblitz <mail@birger-koblitz.de>, netdev@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1534;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=F0n8Z1l+Pzx5nMERAKMYp6drDbOYVuBOQT5DNDLN18A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIPEsr26jq3F5Ah0zRKWPQef1yQZE0wtAbOK2j
 +8KjRlkKlyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayDxLAAKCRCLPIo+Aiko
 1QwWB/0TNu/hmhuKqnq+HBX6B6K/6zJZh70sON3MzqhyozlEOCO8Ed8ytoZabPgWOy1ayw4RW6b
 oIGsQZdJHZlRaXdDoSYWnE8fp2Rc/GDfBjlZkn4iemWEfW6WYV7u1v+JVc+A3/cXl7uCpRUCGS6
 9q9onuFez6IEIgOJtACOviZI1xjPTfkuf4BLpS93Bb/zMHjhMMmRagECA+qswLJrcMXziltlQ1v
 Lp7GNfkFgmnSEmdXRjPvGFWyv2C9eelwdPIQI0GKnEqIRUyo/aMEaPSxQlU4BuzmVr13rm8qaZK
 tfn9nSy2YRuQzfIpJJkAquDZQEV/gf2J7Zs3fAsKJaKdtfIc
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX9YHznl1VWzpj
 oEUYhMZ1/6j0dfILY2naqAYpWbpy4kUOeWmFcFyip7wHnjPUQSnOmTy2P56l7uLwtX3eEWGWO4l
 DYr4YGuAxuwCiyE2B7GtIszj87ZBD/k=
X-Proofpoint-ORIG-GUID: 8lOvhy7WZKaoRmC9JW7xwd43jaQbNKbp
X-Proofpoint-GUID: 8lOvhy7WZKaoRmC9JW7xwd43jaQbNKbp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX5BS9et7jBXcl
 tv/aky4mPKGkYryOecN39Vf+uJDcfeBasRRlGpQEUqApPB0+DYSMdupLXN3r3c3NnTUj5ZDoZnk
 d4WME/dfVrYUKt9Vk0Gyril1jLIljd47RzdxC12XBPtPFXc8tgyvWoWh7mKq4zZ41R3wjJGS0pf
 On4JDOy1EPWgvdQlthXLhsu9mU2pFVnX5P3val6dIMAN+H7/4TZpwhjktXU3XfU8Nfbwxx6t+pn
 EsS7s89vYa4l94O0RHPA+L6Z2YbOexiVV552Jnt8w97OoMQCpVTOFzkY+xVzCpfZpCePW7RTFAG
 QS+vYpbIa04qY63AyklPENBQiIz7ZS0Voq0BO4jf4MdrZJPwhPWUVpQslFdSZo+fQLjnzLkiohy
 8e/EjyK4y8CWjgsdUDTEaOlUJi+ziSUDsgFMuFRUl6n8t00U8mTYmCI+PM4Pf5hG+VQ2IPCa/BO
 EYcjHS1j0BrPfyhNt5g==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b20f133 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Jnh9U5QVQdmLfLD_xj8A:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150030

The driver used to be built because its option was enabled by default. In
net-next the option was renamed, and the default was dropped on purpose [1].

Enable it, as the Ethernet adapters of Qualcomm RB1, RB2 and RB3 need it.

[1] https://lore.kernel.org/20261113190535.0e74cbb7@kernel.org/

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
The option that the patch enables, CONFIG_USB_NET_AX88179, exists only
in net-next for now: commit d7e3ce733ae3 ("ax88179_178a: Update driver
name and information") renamed CONFIG_USB_NET_AX88179_178A and dropped
its default y. Merged through arm64/soc, the patch would enable an
option that doesn't exist yet, and arm64 defconfig builds of net-next
would lose the driver until both trees meet.

It might be simpler to merge it through net-next together with the
rename, with an ack from the arm64/soc side.
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..e4e5bfb804f7 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -495,6 +495,7 @@ CONFIG_USB_RTL8150=m
 CONFIG_USB_RTL8152=m
 CONFIG_USB_LAN78XX=m
 CONFIG_USB_USBNET=m
+CONFIG_USB_NET_AX88179=m
 CONFIG_USB_NET_DM9601=m
 CONFIG_USB_NET_SR9800=m
 CONFIG_USB_NET_SMSC75XX=m

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-defconfig-ax88179-af72d7619dcf

Best regards,
--  
With best wishes
Dmitry

