Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821146;
	b=AAWhLnNZo5dEg7rFgAQL3Up50aI1Na5SoeEi2/Ep8+zV/tmqD5lBDq9BRIQBzOYi8CwU
	 musAU1LRz5A0HYGoAEgdr9Mdw76Roj/zpwEnVCJGn4UNzgcQ3szVQcC7H2jWJo2h55n9a
	 4cKVcr8bBSGGTIXbIPEr/kjyO5QlHtns2wDr5aGn/FBAkwPQtt+5LV31PP9A1dgtUdNu+
	 NpOWo+SiEc5ArvaXvihiKuF2h7R7VsCU2gMabeyKxluQjUMb99Mprf3G4qHqjuSDBkEPH
	 DO9xOG2UbxCgF2JJI4XBRv9aHlFYR1jhCSaUPs8cNIVw8J5BsGbqsaXC3CxXW5eOYzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821146;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mSQak5DdPAWTyZOCw3R49FmdldNRLrtSfZuEtNxRg3o=;
	b=xrAhFqJvIHSsmjUjR/v7OZ2bQ1XtZHdZbACDtSttBjg/Bp4/i5RKUMFYPoDb/wL0HUSJ
	 rInYg1T7w4fKOIdxxMwR25EJCrZWRIvivxPlY0GgKWcbKMAzKSw8/Mt4JXQNLyLGtJEYQ
	 c/dV/gLVryw25ge4/7jnqak/7wU7INZrimNhz2Uo1Xn8DX07ltPsFMEzTgdEoZN+w2SzI
	 UN+1OnseVP7Ela0zjcWp9Y/sXtvSv3JS65WKieNtt+IFM08vJw5SqSAQx2Fl+XfFc/hJD
	 crRX+HO1VF8IWWjcngi9Bq0gVoq/7eSKZK8TU4chMOWS2bU1mD+ZKxoXuA4JVA2nPOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mAK6ITMa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQdSpyKP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D0A606A330
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7D0A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mAK6ITMa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQdSpyKP
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASUS53665891
	for <netdev@vger.kernel.org>; Wed, 9 Dec 2026 12:58:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=mSQak5DdPAWTyZOCw3R49F
	mdldNRLrtSfZuEtNxRg3o=; b=mAK6ITMaIWh8tB1Nsx3Ywc3iG3yXdwsa/0eplM
	pC+z/wiD/ADrK5XAJkKlMRoL7eEXlJwaj/AT2DtLaWt8KnY2Fkoy0Ym/smK27xt5
	Cg3NWUwrSbjnhRjFVvoArs7dSVzElRnTatHvqH0uPRJB9iLD2qTnNFsMGR4Dd/G7
	gEOYYQ7J2tp+hVKFFspxfTIF1vS7zXT7Yu3OU0o4p3zyW24HpdE3sBxL8v89VIp4
	uoihdCVVI97XoKa1/Y543A8HRx3oexnE9M/EKuTqzPSwvaGManI6Wi4vibVT5Iny
	XbZV4JJcU6QDOZVBL+ywnjjY4f1xMTMvX+ligmI51lxW2ngg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9aajk9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 12:58:59 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e66b88b31so14007011cf.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 04:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796821138; x=1797425938; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mSQak5DdPAWTyZOCw3R49FmdldNRLrtSfZuEtNxRg3o=;
        b=HQdSpyKPI1iZ2Mn8dKZV6R1E0WsQQ6IuFzapx6Kx3Hufge3kUWXq0mJHp3Nh6S19j6
         waBV2qc8h2q4fyzOelu2A4SYtmbq5//L6kQcNuH0DSXaeJtpqPx3sTkWRhsW8+54LINX
         cCavmA70WEf7dMvomQD3XDcS6KE/seVO0jEPoiEXtX9aPhqY14eA50v+FVuoY70gsXdW
         uDA9x2Pz3ABmB4tu66YsOpsMd1ST6OJfCGztd5Zm7z82uux+LYT9Wkek/ku/j2lWpoiE
         O0ducs+YjO1Rw4GspyqxH291EvXKgp7ZK+0ZnvmcGI1uLcQ1Pp/74QFk2jLgn6D2Kyjn
         8pTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821138; x=1797425938;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mSQak5DdPAWTyZOCw3R49FmdldNRLrtSfZuEtNxRg3o=;
        b=GFdA7B1qKph+XLQzxw8P4VqlJWJaCZPk82wkKjpA9KcMgvLgHygBZKRMNRuEZIVOOY
         2VBWpT+guWoy5Mn8keDTfkAobtsBOTw8+dxU9LoXEWFaz+tiFfyOHCDtctiPV9VI/S8R
         NqgIDufICqZnkmNPJBos0ISNnlU+PmFdinwabgoexF2JZ9MrAbsdz7W2v0JoQqzFfNxj
         Zg8kJ8JID9lAH7qZLTnqRetvpu930n0Ffz3nJXQRe7d6ik+fwXQEg/4+qGo/Nj6c4G+U
         RDEP1aPj5gnFNeeJPL62kgrHCkIatiiGg9K9u7G1YoXbJkl0hl66w6rCXkIPN+tndU5B
         tCgA==
X-Gm-Message-State: APuU4Z8EmNP2p+4Q0KPyqVonA1qjiUonWyN83fhKB1YAj5+e0JnTvyT9
	WihJKh5BeBLWxRwb8E1aPTJ4YmROGvbTo3CtbmsouUjPdca7SPi87cwZZ73SQ2FdWs4MinWtCz3
	A1E91DZ2OlBKZwDDmnTDIB4Igvnjnjmzvaj6+WJ1gv0Xfdyz3IRVTxFP1H5Y=
X-Gm-Gg: AZFdTZeGwWElGwH00FsWsvmF0bOuKNytnsCxTz67mF8CqfyViIGYEqV/6W+8YNPinez
	bA4Yqz6sD+0dyYVWRCa2LnryC6cb4Ny+mxo+BexmCJmlU7PCRn+IihlB0JU6hdFZG9i7pRm6I+Z
	N3BJw2NxELw2mxvQAnfSeTtW5iFnt0nBC6OfkouDKBQrWRkVUS93sj2HHRJ9rZWgtIGLlzPuf2J
	KIqlIvXQYq094P87lws3XiL662XGuDb8CO94IEOlPztObj1o7+tff0wng22WVAe/QNjHIjvpOFL
	ralffzifEPr8ZXT3RNHLOxbL8OI+DuVgHpbJdefilQ+OzLyjcD+hv5jAl3n0X/MWLCZIf8YL/AP
	hxVouNXLTSo61Bmrnp/Gq5TFTtWzWXHg+d1eB7kpAr2rB0qImSassAZbCPzIuRceaNZHQX7qRWc
	xshgyI/nyCKTygFY4Pgewv23bCyhyEmGPvjQ0Ii4ejFRCPmfR9cfJJjBxLTbZIvETD6V4J+AXB9
	n0=
X-Received: by 2002:a05:622a:2506:b0:54d:ac62:b7f5 with SMTP id d75a77b69052e-55e7d8ca179mr32959411cf.3.1796821137613;
        Wed, 09 Dec 2026 04:58:57 -0800 (PST)
X-Received: by 2002:a05:622a:2506:b0:54d:ac62:b7f5 with SMTP id d75a77b69052e-55e7d8ca179mr32958951cf.3.1796821136981;
        Wed, 09 Dec 2026 04:58:56 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d8ffd9sm34468085e9.3.2026.12.09.04.58.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:58:56 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 13:58:43 +0100
Subject: [PATCH v2] net: wwan: core: don't expose ports before their driver
 is ready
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
Message-Id: <20261209-wwan-port-ready-v2-1-82cea1f50547@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNzQ6CMBCEX4X07JK2BAVPvofhUJZFaoRilx8J4
 d0tePYyyZfMfLMKJm+JxTVahafJsnVdAH2KBDamexDYKrDQUp+VlheYZ9NB7/wAnky1AGFaqiS
 XaZKjCKveU20/h/Fe/JjH8kk47Jq90VgenF+Oy0ntvf/2SYEC1LLMEKXKdH1zzPF7NC90bRuHE
 MW2bV+Y+O0VxwAAAA==
X-Change-ID: 20261207-wwan-port-ready-ec5b1390539c
To: Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Stephan Gerhold <stephan@gerhold.net>,
        Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>,
        Liu Haijun <haijun.liu@mediatek.com>,
        Ricardo Martinez <ricardo.martinez@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: netdev@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-usb@vger.kernel.org, stable@vger.kernel.org,
        Sashiko AI <sashiko-bot@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b195093 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=c92rfblmAAAA:8
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=stkexhm8AAAA:8 a=J1Y8HTJGAAAA:8 a=20KFwNOVAAAA:8 a=j8Cu_9a8AAAA:8
 a=QyXUC8HyAAAA:8 a=mpaa-ttXAAAA:8 a=ag1SF4gXAAAA:8 a=YfSWaImZXQGf4DxRwF8A:9
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=GvGzcOZaWPEFPQC_NcjD:22
 a=FO4_E8m0qiDe52t0p3_H:22 a=pIW3pCRaVxJDc-hWtpF8:22 a=y1Q9-5lHfBjTkpIzbSAN:22
 a=A2jcf3dkIZPIRbEE90CI:22 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-ORIG-GUID: aurVG6HaVY_-DWNmaRX5yZsapy7yvZSd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfXwl/9E1wFGqhJ
 Tfr4zq7XBl25kI+hTsXwVsB2QsdxvzejiccIGVqFo9XFE8FXmuyjV8TNrx+SlFJ2UyPAGyrdh6v
 DXlB5iCtsSdNV8uMF9xLDwOqQE4AZUEr3kQI5NPkmXJk1vOc2yI016aGaLBzRIWK69OoANuueru
 or28pQCg2LePIgX+vj3o3Kh+u++uK15RtCk9YIS5ofB2W3AZrGnMlUGH3aN3EVUiwf4osh1klc8
 Hc2E5t7x9ODu/xrc5pXQ02gJJI+pUJygJrnk0qzMxh01jI2GFNZNm+UDNn+enMsN29y3lU3568/
 wu2Zd7bbWGlDLlVb+qvA4hPMuCW6ahyZ3vwZGqp4xTrLu82P9UsH/X3U75Pr70FzyItkYUMk7pU
 I5/HTrLqU3TbEesIAg7+LFN0Se0coEOGQXKNUqSNm3O1iHGWwvtZl12uo9RUu47BlMdRmKYol0n
 Ub/nI1YuiQGddDLSiFw==
X-Proofpoint-GUID: aurVG6HaVY_-DWNmaRX5yZsapy7yvZSd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfX1YsaBCiO8M8A
 4FcJGaVLqX81W/hmhh+V/s0TZps98aHowuEbwi0XZIGkmZ2XdUER5FlVd+AIZp6HN81IxNLnXXA
 oDDfqfqrcMGTWbdCJRJsLhzZQ7bl4Ag=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090048

Since it was added, wwan_create_port() registers the port device, so the
port can be opened and started before the function returns. Port drivers
only store the returned port pointer after that, and their RX and TX
completion paths read it from that field. A port opened in this window
can complete a transfer while the field is still NULL, e.g. in
mhi_wwan_ctrl:

CPU 0                               CPU 1
=====                               =====
mhi_wwan_ctrl_probe()
  port = wwan_create_port();
                                    open()
                                    write() -> mhi_wwan_ctrl_tx()
                                    mhi_ul_xfer_cb()
                                      port = mhiwwan->wwan_port;
                                      wwan_port_txon(port); // NULL deref
  mhiwwan->wwan_port = port;

All in-tree callers follow the same pattern: mhi_wwan_ctrl and cdc-wdm in
their TX completion and RX paths, rpmsg_wwan_ctrl, iosm and t7xx in their
RX paths, and wwan_hwsim in its NMEA emulator.

Add wwan_port_set_ready(), which the driver calls once it has finished
setting up the port. Until then, opening the port fails with -EAGAIN and
its ADD uevent is held back, so userspace waiting for the uevent never
sees a port that is not ready.

Call wwan_port_set_ready() from all port drivers once the port driver is
ready (e.g the port pointer is stored).

Fixes: 9a44c1cc6388 ("net: Add a WWAN subsystem")
Cc: stable@vger.kernel.org
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-417e8399-9176-44af-a374-208edd94f882
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Changes in v2:
- iosm: mark the port ready only once it is stored in
  ipc_imem->ipc_port[], which the RX path reads it from (Sashiko)
- Link to v1: https://patch.msgid.link/20261207-wwan-port-ready-v1-1-c20b8cc0182f@oss.qualcomm.com

To: Loic Poulain <loic.poulain@oss.qualcomm.com>
To: Sergey Ryazanov <ryazanov.s.a@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
To: Andrew Lunn <andrew+netdev@lunn.ch>
To: "David S. Miller" <davem@davemloft.net>
To: Eric Dumazet <edumazet@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
To: Stephan Gerhold <stephan@gerhold.net>
To: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
To: Liu Haijun <haijun.liu@mediatek.com>
To: Ricardo Martinez <ricardo.martinez@linux.intel.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: netdev@vger.kernel.org
Cc: linux-remoteproc@vger.kernel.org
Cc: linux-usb@vger.kernel.org
---
 drivers/net/wwan/iosm/iosm_ipc_imem.c  |  8 ++++++--
 drivers/net/wwan/mhi_wwan_ctrl.c       |  2 ++
 drivers/net/wwan/rpmsg_wwan_ctrl.c     |  2 ++
 drivers/net/wwan/t7xx/t7xx_port_wwan.c |  2 ++
 drivers/net/wwan/wwan_core.c           | 32 ++++++++++++++++++++++++++++++++
 drivers/net/wwan/wwan_hwsim.c          |  2 ++
 drivers/usb/class/cdc-wdm.c            |  2 ++
 include/linux/wwan.h                   | 14 ++++++++++++++
 8 files changed, 62 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wwan/iosm/iosm_ipc_imem.c b/drivers/net/wwan/iosm/iosm_ipc_imem.c
index 998493b730b0..1f67e27d0603 100644
--- a/drivers/net/wwan/iosm/iosm_ipc_imem.c
+++ b/drivers/net/wwan/iosm/iosm_ipc_imem.c
@@ -608,11 +608,15 @@ static void ipc_imem_run_state_worker(struct work_struct *instance)
 				continue;
 			}
 			if (chnl_cfg_port.wwan_port_type != WWAN_PORT_UNKNOWN) {
+				struct iosm_cdev *port;
+
 				ipc_imem_channel_init(ipc_imem, IPC_CTYPE_CTRL,
 						      chnl_cfg_port,
 						      IRQ_MOD_OFF);
-				ipc_imem->ipc_port[ctrl_chl_idx] =
-					ipc_port_init(ipc_imem, chnl_cfg_port);
+				port = ipc_port_init(ipc_imem, chnl_cfg_port);
+				ipc_imem->ipc_port[ctrl_chl_idx] = port;
+				if (port && !IS_ERR(port->iosm_port))
+					wwan_port_set_ready(port->iosm_port);
 			}
 		}
 		ctrl_chl_idx++;
diff --git a/drivers/net/wwan/mhi_wwan_ctrl.c b/drivers/net/wwan/mhi_wwan_ctrl.c
index 387ab1bb0c41..af294c9554cc 100644
--- a/drivers/net/wwan/mhi_wwan_ctrl.c
+++ b/drivers/net/wwan/mhi_wwan_ctrl.c
@@ -374,6 +374,8 @@ static int mhi_wwan_ctrl_probe(struct mhi_device *mhi_dev,
 
 	mhiwwan->wwan_port = port;
 
+	wwan_port_set_ready(port);
+
 	return 0;
 };
 
diff --git a/drivers/net/wwan/rpmsg_wwan_ctrl.c b/drivers/net/wwan/rpmsg_wwan_ctrl.c
index cadc02fd13a4..170baeb30759 100644
--- a/drivers/net/wwan/rpmsg_wwan_ctrl.c
+++ b/drivers/net/wwan/rpmsg_wwan_ctrl.c
@@ -134,6 +134,8 @@ static int rpmsg_wwan_ctrl_probe(struct rpmsg_device *rpdev)
 
 	rpwwan->wwan_port = port;
 
+	wwan_port_set_ready(port);
+
 	return 0;
 };
 
diff --git a/drivers/net/wwan/t7xx/t7xx_port_wwan.c b/drivers/net/wwan/t7xx/t7xx_port_wwan.c
index d2529df7592a..73b894fdd537 100644
--- a/drivers/net/wwan/t7xx/t7xx_port_wwan.c
+++ b/drivers/net/wwan/t7xx/t7xx_port_wwan.c
@@ -164,6 +164,8 @@ static void t7xx_port_wwan_create(struct t7xx_port *port)
 							&wwan_ops, &caps, port);
 		if (IS_ERR(port->wwan.wwan_port))
 			dev_err(port->dev, "Unable to create WWAN port %s", port_conf->name);
+		else
+			wwan_port_set_ready(port->wwan.wwan_port);
 	}
 }
 
diff --git a/drivers/net/wwan/wwan_core.c b/drivers/net/wwan/wwan_core.c
index 7097b58dafde..0efe4b122597 100644
--- a/drivers/net/wwan/wwan_core.c
+++ b/drivers/net/wwan/wwan_core.c
@@ -47,6 +47,7 @@ static struct dentry *wwan_debugfs_dir;
 /* WWAN port flags */
 #define WWAN_PORT_TX_OFF	0
 #define WWAN_PORT_EXCLUSIVE	1
+#define WWAN_PORT_READY		2
 
 /**
  * struct wwan_device - The structure that defines a WWAN device
@@ -476,6 +477,9 @@ static int wwan_port_register_wwan(struct wwan_port *port)
 	mutex_lock(&wwan_register_lock);
 
 	__wwan_port_dev_assign_name(port, namefmt);
+
+	/* It's too early for ADD uevent, port driver may not be ready */
+	dev_set_uevent_suppress(&port->dev, true);
 	err = device_add(&port->dev);
 
 	mutex_unlock(&wwan_register_lock);
@@ -587,6 +591,9 @@ static int wwan_port_register_gnss(struct wwan_port *port)
 
 	port->gnss = gdev;
 
+	/* It's too early for ADD uevent, port driver may not be ready */
+	dev_set_uevent_suppress(&gdev->dev, true);
+
 	err = gnss_register_device(gdev);
 	if (err) {
 		gnss_put_device(gdev);
@@ -683,6 +690,26 @@ struct wwan_port *wwan_create_port(struct device *parent,
 }
 EXPORT_SYMBOL_GPL(wwan_create_port);
 
+void wwan_port_set_ready(struct wwan_port *port)
+{
+	struct device *dev;
+
+	scoped_guard(mutex, &port->ops_lock) {
+		if (test_and_set_bit(WWAN_PORT_READY, &port->flags))
+			return;
+	}
+
+	if (port->type == WWAN_PORT_NMEA)
+		dev = &port->gnss->dev;
+	else
+		dev = &port->dev;
+
+	/* announce port device availability */
+	dev_set_uevent_suppress(dev, false);
+	kobject_uevent(&dev->kobj, KOBJ_ADD);
+}
+EXPORT_SYMBOL_GPL(wwan_port_set_ready);
+
 /* Raise DTR/RTS when an AT port is first opened, as a TTY does on open.
  * Unlike a TTY the termios baud rate is not used. Called with ops_lock held.
  */
@@ -785,6 +812,11 @@ static int wwan_port_op_start(struct wwan_port *port)
 		goto out_unlock;
 	}
 
+	if (!test_bit(WWAN_PORT_READY, &port->flags)) {
+		ret = -EAGAIN;
+		goto out_unlock;
+	}
+
 	if (test_bit(WWAN_PORT_EXCLUSIVE, &port->flags) &&
 	    !capable(CAP_SYS_ADMIN)) {
 		ret = -EBUSY;
diff --git a/drivers/net/wwan/wwan_hwsim.c b/drivers/net/wwan/wwan_hwsim.c
index 34eea3edc824..92743964d8df 100644
--- a/drivers/net/wwan/wwan_hwsim.c
+++ b/drivers/net/wwan/wwan_hwsim.c
@@ -340,6 +340,8 @@ static struct wwan_hwsim_port *wwan_hwsim_port_new(struct wwan_hwsim_dev *dev,
 	debugfs_create_file("destroy", 0200, port->debugfs_topdir, port,
 			    &wwan_hwsim_debugfs_portdestroy_fops);
 
+	wwan_port_set_ready(port->wwan);
+
 	return port;
 
 err_free_port:
diff --git a/drivers/usb/class/cdc-wdm.c b/drivers/usb/class/cdc-wdm.c
index 1745d9f51a1c..0a0241c43a5f 100644
--- a/drivers/usb/class/cdc-wdm.c
+++ b/drivers/usb/class/cdc-wdm.c
@@ -946,6 +946,8 @@ static void wdm_wwan_init(struct wdm_device *desc)
 	}
 
 	desc->wwanp = port;
+
+	wwan_port_set_ready(port);
 }
 
 static void wdm_wwan_deinit(struct wdm_device *desc)
diff --git a/include/linux/wwan.h b/include/linux/wwan.h
index 23a8a8ee473d..02a5d00d034a 100644
--- a/include/linux/wwan.h
+++ b/include/linux/wwan.h
@@ -106,6 +106,9 @@ struct wwan_port_caps {
  * drvdata will be placed in the WWAN port device driver data and can be
  * retrieved with wwan_port_get_drvdata().
  *
+ * The port is not announced to user, and cannot be opened, until the caller
+ * marks it ready with wwan_port_set_ready().
+ *
  * This function must be balanced with a call to wwan_remove_port().
  *
  * Returns: a valid pointer to wwan_port on success or PTR_ERR on failure
@@ -116,6 +119,17 @@ struct wwan_port *wwan_create_port(struct device *parent,
 				   struct wwan_port_caps *caps,
 				   void *drvdata);
 
+/**
+ * wwan_port_set_ready - Allow user to use a WWAN port
+ * @port: WWAN port created with wwan_create_port()
+ *
+ * Announce the port to user and allow it to be opened. Before this call,
+ * opening the port fails with -EAGAIN. The port ops can be called as soon as
+ * this function is called, so the caller must be done setting up anything
+ * they use.
+ */
+void wwan_port_set_ready(struct wwan_port *port);
+
 /**
  * wwan_remove_port - Remove a WWAN port
  * @port: WWAN port to remove

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-wwan-port-ready-ec5b1390539c

Best regards,
--  
Loic Poulain <loic.poulain@oss.qualcomm.com>

