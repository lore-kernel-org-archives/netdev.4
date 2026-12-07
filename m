Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656371;
	b=VjDPB/8DackBp3f5HvEnZ9JuGU1wiBR+vdd/SBlrzGT/gWSr1NyFK5hs+wWSTLmfFcLW
	 3LaRU4PRL0z8emT8CFGFv1ImIGxq466oFuVHvSkAIJKrYcVwEshAotaTNNP6CkR0FXCB6
	 pOEXzkbhZSoT6Faq3+An48RqaoBB2pVppHYppHQHgbLX3C38GzJC4EZTi5rJ0QTQIFDJU
	 kHHFocMFp5WyBPDuEkKUB42voP11J3EPbVD9nBJlQ/Ykl5OzqOmUJ0a0kPcP+rx29CQOv
	 UyWrGA1Aw7MJmt/OWkUwN5aO/GBuKN1U47V75V3pLGi01hx3DjbyyVa2O/rPDs9pLRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656371;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WhnOb527wNhq3IJioicYINrFVK6hwqWNPR+BwmZRoR8=;
	b=hqvQpuCNEDcfRlAM3OGezvNV+OyvV4Frh9WiKAISN3RQj316sB9JZMKE7J27p9815dgl
	 ix/kX8f7Mu/2n2rxcAKFbp6K+MJOGEP/ymbyH0oiV6Wai9A+X+Ut+UmjUoxTF+jKBkQet
	 4De44HCAQw7s8YO7H1nSt0DGYW9B0SN5VwU4PNhYlGT0A3vXzaeAvJ5maHps3/O+ZFb92
	 gAea9uANaPAHS5zn4b3BvgUymXMmW5fbAikGkvP6z3V8lJnAEAu+qmZQfSOWOMjQ1fehy
	 qAow8KdiwqozMExYnuruBgrnaYspxE8wSGVNM3v9Ql/9wM6xXnKGHCGtSR/9lXBYIEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aSp3TQQH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XEbmiPSe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D011606A68A
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 15:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D011606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aSp3TQQH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XEbmiPSe
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR7p3840448
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 15:12:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=WhnOb527wNhq3IJioicYIN
	rFVK6hwqWNPR+BwmZRoR8=; b=aSp3TQQHotQsxANuWHwHDYn9r9kCVJjWWG+eLy
	kCjZuQ1KFJHocjdWGh8pH/4ZnyIT8piQtzWVrk7NV2sJhnTfCuWKtGkmgL39nksf
	mMPVtzjUG7NuKH04g1RmKa0NW41qombKA0CyrkfVCAUzm1pT0J4wdz0gU5uvcJ3p
	kwV3acurRYza7TuTt5WVBEc+NuwDLtxgHt2P80vIGzItJGgRE3sl4Crq9AOP3UJZ
	Ty9GJU/kRrA5zp0a+n+NU+968RUnSW2nGUlA/rGyzy2htvOhs6iAVDu/oBNdOEOv
	f9VXKACV6EWDpkWQjoJzBPeSdpOWskIp9kRgjr3Qo41Ywwfg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9j7je-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 15:12:48 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2ecff433dso2859480137.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 07:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796656367; x=1797261167; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WhnOb527wNhq3IJioicYINrFVK6hwqWNPR+BwmZRoR8=;
        b=XEbmiPSe8m+qft3B7YN8E9RfA5suVG2N3rP6LZOwDOrActCsGHkfRNYE5rcVctDY4q
         i3xXOJmucNSV3YUSrKm+GUmUqn1Rni+9ENYq5F/4BWXkq7PlZXB41CRphlxjmkZWrDYk
         bvRcoW4GWKNst+ilZoBiSegJDzaG6xC6p38PUrfrNHFATdSLB0z7SkhzXEZ4REmgtVQJ
         M1rn9ztvYBpbPUrlQXmzZBNy3Hkjer/0DZuF7VfPTH9UywF9Nbj9RB71+UhKtXETLz1Q
         am4ThX3oUmoreum3ZBDVrb2rNtFnjkawv8Rqx0medlv6OkqXATPX18uavm8NJvoCXWEY
         kGYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656367; x=1797261167;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WhnOb527wNhq3IJioicYINrFVK6hwqWNPR+BwmZRoR8=;
        b=GFoaMaA8yIjDG8gtCJ0BxLx7mVRsbpFnYvzcn6gEkV3LadjaiJntCAMSUn71Dq4fDL
         HM2grZREAaLo3EBplrvV+Aw+aodw8tOzC0LntcQ8yavGpdFPEHFx3C5tMDNGVXsdi7oJ
         NtSls0VucyklM+6RIR5QhIOrMOhWpp7uCXFbEA8xLtOzS48nvsSKayBSDAexEyaKX8y4
         +lXM3lie1yAxdmWYpedgmR3rqmXOmEhJ7yXwqfxGQWHCKC/K+u19iesTfObr6VPtAuuO
         Nz/GvJ2OJedCZ7M+qnK6vUDgvl7NAEd/WOwCDs3khk2PEqDgajHNHqPyoQ/QNIWcGXrv
         vm+g==
X-Gm-Message-State: AB4q+uEIErA7S59R5xms5bFYuiEu73NkNZ9uxpaWqCBZ6hhG5Vvm5GWE
	S2EOqQfqST2wePNKSnwFcassC8p2UhX0xvTZ8ulzZeV7VySVJKG1wuw2IEldRbp27ebgoKwSmtO
	/rmevFbU1XDgG/fwL/HqAK6ldi1xc+8z7hOa1vnGREug5mgxKyZuMDvcpbmA=
X-Gm-Gg: AZFdTZfyyQF1ORoS40jsUKvAHW4xkEJn3HFSgPA6OkhemDm/RoeBCKG7s4mGxwUBXIO
	u6+qwHzdPxq5hAJTy1Sk9lh5J4DDDXX3KdMnHIJt4ebXQNqYNK2eqvzOioMa2ZfFQohBYVHz34O
	tM2NlIIJThVQUTueoYoseqinBtiNFsx7xJUyVHKVrDHF5vopsH4xmwUm2xfqdEMTmZA1itOO/t4
	E0F6m37+LuG8ZoYEEQyoUtb5GP5QDfXqdN/qPJ4PruIQYC1/jtwbnLx/4TPoHjGPFr6wibeFhes
	U3RLJsDX2k2jC1sAHxkusfDiLrCqNquwQ6I4asO13kc/563AFfzxxg2NskgvkEg1WZUTx7a+CbO
	NlPHlro9XkQ2Y+dQM5MLBSJubp52e9Waee8dOAObfq1iChGw02T2vZD1WxjME3ME9JM8oVcblxl
	GSX8KpQ5CzkKeEWGntHc4gET0nMXq5Rb4xTGukmNonjk5zbKZQVyGx82ekNkjqpEBo8Jhkmzt53
	xs=
X-Received: by 2002:a05:6102:509f:b0:7d2:cbb5:71fe with SMTP id ada2fe7eead31-7daec868eb9mr9522042137.29.1796656366642;
        Mon, 07 Dec 2026 07:12:46 -0800 (PST)
X-Received: by 2002:a05:6102:509f:b0:7d2:cbb5:71fe with SMTP id ada2fe7eead31-7daec868eb9mr9522005137.29.1796656366037;
        Mon, 07 Dec 2026 07:12:46 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e06sm24663291f8f.24.2026.12.07.07.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:12:45 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:12:43 +0100
Subject: [PATCH] net: wwan: wwan_hwsim: fix UAF on concurrent destroy
 writes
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
Message-Id: <20261207-uaf-wwan-hwsim-v1-1-8ff820131a09@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrDtgRsjCq5QuYjrREZpKRhshe
 PdGXb7F/wWUk7BC3xRI/BOVb6wwjwb85OLIKO9qoJasIUO4uYA5u4hTVvmgGbxrQxc6awlqtCQ
 Osl/D5+u2bsPMfj0vcBx/eAy3InIAAAA=
X-Change-ID: 20261212-uaf-wwan-hwsim-1bca0f3f3662
To: Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Sashiko AI <sashiko-bot@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX6ZcrNTKWbAgS
 GX9k3UdjiiRYi16k6uu8UshoeVVw7OsKdBat+UpiS7OT/zSANj6eJwhY8/juAMSzR8KO9yAIrGd
 xzjDQewdsiW8iX6Lu/xYOozi48M+iBqupZhPUQreepyPbYr8D5noWu9Lp8hPA4rIbgTT0Qk5gGH
 8ocfLJt3TWzD7OtpTTq5n3lMt1mmwizOxNvQ52/kd3vFAzNmkjix/XUqWLWN3pMDDjQ1Xsj2uNs
 FKsFl53yUROWwNiZ4EyV1mL2j99sOcoKWuLB/5au/l/JqrUxs06rRWpj47SZzKIAo8lJ9l0913W
 oYpS4Jw40wNvEGaKIW7y6hTmRWSBT93bcwYBoZeB3xBgU5Uslbk9b9/k8YwrLnbv883qDXIAI8Y
 TTLbW5eiQafV/qgyEUCRvugLqFVFmV14wau1azENDAAy6EyL1FV14qxwVDqT+wyxnkvYW3rKzJX
 Z4ZYq/K7f6AnjxoEDnw==
X-Proofpoint-ORIG-GUID: mbQ4J6Ef_yOGIze6ZGdMrx2L3vWftNfi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfXz89s/dihbD90
 cmpMVEkU+eB4LyogEe+XJEz4WtBTzL2i/SQYA9ip3VMW0pDsye6Dbj81rBgm8XeOHIjqMMdfpqs
 hlpbk3WfqxAdYDo0zJwmKXkGEXHiyz4=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16ccf0 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=16OmwcK2KGIGKavgrpQA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: mbQ4J6Ef_yOGIze6ZGdMrx2L3vWftNfi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070050

Concurrent writes to the "destroy" debugfs file of a wwan_hwsim device
(or of a port) can queue the deletion work twice. Once a worker starts
executing wwan_hwsim_dev_del_work(), a second write can re-queue it
until the debugfs file is removed.

The running work then calls wwan_hwsim_dev_del(), and unregisters the
device, which frees it from the release callback. The re-queued work
then runs and dereferences the freed device:

  CPU 0 (worker)                      CPU 1 (debugfs write)
  wwan_hwsim_dev_del_work()
                                      queue_work(wwan_wq, &dev->del_work)
  wwan_hwsim_dev_del()
    debugfs_remove(dev->debugfs_topdir)
    /* cancel_work_sync() skipped */
    device_unregister()  /* dev freed */
  wwan_hwsim_dev_del_work()  /* UAF */

The same applies to ports with wwan_hwsim_port_del() and kfree(port).

When running from the deletion work itself, use the non-waiting
cancel_work() to drop any pending re-queued instance.

Fixes: 9ee23f48f670 ("wwan_hwsim: add debugfs management interface")
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-a0216bea-7c77-47a3-a905-f04f0fc9c083
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/net/wwan/wwan_hwsim.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wwan/wwan_hwsim.c b/drivers/net/wwan/wwan_hwsim.c
index 34eea3edc824..9f74020981e2 100644
--- a/drivers/net/wwan/wwan_hwsim.c
+++ b/drivers/net/wwan/wwan_hwsim.c
@@ -352,9 +352,15 @@ static void wwan_hwsim_port_del(struct wwan_hwsim_port *port)
 {
 	debugfs_remove(port->debugfs_topdir);
 
-	/* Make sure that there is no pending deletion work */
+	/* The debugfs files are gone, so no new deletion work can be queued.
+	 * Make sure there is none left pending. If we are running from this
+	 * port's deletion work cancel it without waiting. Otherwise, wait
+	 * for a running instance to complete.
+	 */
 	if (current_work() != &port->del_work)
 		cancel_work_sync(&port->del_work);
+	else
+		cancel_work(&port->del_work);
 
 	wwan_remove_port(port->wwan);
 	kfree(port);
@@ -460,9 +466,17 @@ static void wwan_hwsim_dev_del(struct wwan_hwsim_dev *dev)
 	/* This will remove all child netdev(s) */
 	wwan_unregister_ops(&dev->dev);
 
-	/* Make sure that there is no pending deletion work */
+	/* The debugfs files are gone, so no new deletion work can be queued.
+	 * Make sure there is none left pending. If we are running from this
+	 * device's deletion work, it may have been re-queued by a concurrent
+	 * write before the file was removed: cancel it without waiting, since
+	 * we cannot wait for ourselves. Otherwise, also wait for a running
+	 * instance to complete.
+	 */
 	if (current_work() != &dev->del_work)
 		cancel_work_sync(&dev->del_work);
+	else
+		cancel_work(&dev->del_work);
 
 	device_unregister(&dev->dev);
 	/* Memory will be freed in the device release callback */

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261212-uaf-wwan-hwsim-1bca0f3f3662

Best regards,
--  
Loic Poulain <loic.poulain@oss.qualcomm.com>

