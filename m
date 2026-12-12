Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058100;
	b=aU77W6Usj1fhvwaX3Imn8dEdYUwSeu/F7U+FWAjZDqczwkLYUS6GEOeJzpRBTg7MF28C
	 N7J4o5+TqDZBBmVxvYpHEpqKUac7d5x5SQC0UoJLQQlRKWMi/KxVYWKoj+rorjBrd/0Jn
	 D6XF0sVat+QHS2/O6gIeRKRdJS+Bl573fVLk+OrTpTs4eXrJFdbJN2XCLHYWNXe0/v/C1
	 MMwLNYmbYT3B96uHkSiiUJ1AKirIIgFiGzdETGX0G9+HRF90UlHvrm8R4Fe2sUC2caz55
	 NN74rFYGos+40yEsQIddwPfAdmySTedlIwnF6xwQC1xjlLZYIHc+yTn3As9CqK/vjyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058100;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 References:In-Reply-To:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:Thread-Index:
	 Content-Language:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KT4xZhxC3fHg9icRvjN8EsbOGFsrWoznPEazLS8Hu+g=;
	b=EVAbagXO2I0R/5Qbu2m+L5OYaGG/ZuzMXVXDmbwbxWSeZwMqwTRZs9vMJA5Uec/9jN9v
	 zCJj86CvexmdKCrXKGE4oT/TKPtAmuXNZFwi8TrWOZ2Ksl4G6pve6y3GsEgSxN5+zJojb
	 S8OIA8DDAY/UhOUTACmCZnyYqheX4eoM5g5VTU0h7NymEYbZuahOA9RbZT9c2L+EhLz6t
	 xgexK8zQL5oEa2rze1HjKXOjNgBaJje5j7Xgbb+F6rX92K+32HRYqelF/PSheAO58IJw2
	 SjPouZdqkjGActJhEdkJkVUs2riOH4uDXnq5FmRff5D9qZ/qpPxIdodRabHqkOCUGRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j6ojbH9Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S+DtVznT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA764606A327
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 06:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA764606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j6ojbH9Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S+DtVznT
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58c5H1828681
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 06:48:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KT4xZhxC3fHg9icRvjN8EsbOGFsrWoznPEazLS8Hu+g=; b=j6ojbH9YUOHyO3c4
	c/AkIp0QB9yA/L1a0uJGzaEEhe0wsUvtPX7SsKbzao+E5P9KqiBifxXO0gVY9zGP
	F6XVRODbFhKc66JqaEKTZTPjRHDyZr2Vw7FmDcfl1kNS977R4+GUjhbr9efD6rUv
	HVkTbs5Mb5la3k4wg3mhI5dR/m+ZYeJN3AyLhBRoHGW2o/sHK2WkPG9CYiWp/bUP
	x+GLUFm3xv8zDZe+/M9yKdmX8z6zqZaQsx8J5YoPmpeYaYNiEuEmReZPClqzX3P0
	hLJxxHakIpOaJkRGGbuVjxGF3pUzYMrvpVZUi32cCj2tQ3mrsuwUSOYiiDW6aIX1
	G1Ml4A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd86aw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 06:48:18 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso2759125eec.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 22:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797058096; x=1797662896; darn=vger.kernel.org;
        h=content-language:thread-index:content-transfer-encoding
         :content-type:mime-version:message-id:date:subject:in-reply-to
         :references:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KT4xZhxC3fHg9icRvjN8EsbOGFsrWoznPEazLS8Hu+g=;
        b=S+DtVznTdBxrxencf+gVV/qmBKQWuW4fTX/qRIoz9ldvBGufVrAcKeSJ9FKAXJgLOY
         2h2HbbkpBv792JmPtTyBNdsJ1zSQsThcKt3FXieR6IUSH4FEHddMA8I8utFq9ra4zx3N
         pn+UmfKTeHRhywqnSmnZt902+vu0xTRi/2oVK7tSPqgpvTFP3APDr0yT7wDWurxeAO5h
         RIIpBxQKCS1+lONUibRPHT1h+VLJg5Ha5e6ir5wCERTADWWSTOLzFWghvYKTeqjF+FZX
         NOtUpfqHwP7BIQFFsqJGVhLZT8dHyBdW+Fr+q14AHXzJtqrftlmqe90ksXgjI8sazLS0
         twdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797058096; x=1797662896;
        h=content-language:thread-index:content-transfer-encoding
         :content-type:mime-version:message-id:date:subject:in-reply-to
         :references:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KT4xZhxC3fHg9icRvjN8EsbOGFsrWoznPEazLS8Hu+g=;
        b=F6pYb88vCDXUSZ/DYRW21mwr6PaNstxEAVl0fN+G18S89WMLph2pCO5u44MX44D91a
         9nusMQd9pJrx0w9lECG//GjINaLlGDU3XjUBUVHVxxqBHeq26baKlCHttMfdjYeZRbFG
         /FwyTjQGG68BtIV2BVwfolmHYHvMg6sHfC1ZN1JkSDrWHTCWNZapSA7Iby8Q3rBVZjXW
         8KwZsDTlchUCR8ctOFUkIUXTamoIvZkRfn06B/QpyEhsjXFzFy07noH2iOkSBY58rl4l
         w2lBK+lYYvhmzAXc42gX8H4X5kTMWKTPcbG4Ttu2Vv1QsdorOLjRYv/mlxKIC+e2E9P3
         4Yeg==
X-Forwarded-Encrypted: i=1; AL+hErGTlw/WIK/ywwxokQ8aWZXOgZPEdV5dZvg6Odg2ZwxTGJx9306fr02cCenEG/lVbfhRBxQRtbo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPn2fY1xJqE7PedaopVsIby+0+BKpE60Kf7kPyJ7EVWfeaH7Bk
	JkFzIWcvgbcp9CXbKixjd+9E4JKLzOcp2eMutMDZU4R49pYHM0Hus3ggoORbZvUb4ODcL3VC1az
	eaVqoJedYqB7dpsrdQAfo90zihHjN0SGKucsBuN6o/Q1oEm1CgnEdmes6q5s=
X-Gm-Gg: AZFdTZcU1ohHAwdDcUw+t5DIhOuZK417RP3+TNAe9yT08LrBGMXXzBEMKauO5qmo7Jr
	IaGIM7a5fGSEjgC2JI1cOscLA6bHq7tIpdzCkrzDfrMvjfZMwreqiEXmA2dCebkT6Fm68xGR49G
	snew3mJcobDTQcdGr3cdW0oPGCXfUcO37koZtgkkbAFXpFzfy/m7eNsNTMTsM1PWi+4H+x0NH9Y
	d00aAFN37GOs3IleqGv19ho9sd0PlPZDKUYXoQePiLJctO4if4vNJNLftTy3mnRmjOn5nHZWzv6
	jyxe93y3pDFmRr/K+fZuwD1E7L1xFUGOdY1dvJboyA4pxNJvwKJsIvvO5DYVv2JaIST5fZn54Vd
	t6vkWASB8MLHSOClGcGYK3tl99pUt0YPF4x47GTVnZJH8QbeLIJvDzFha5F1dVLWF/++bdzKo1k
	/rBI3w6kAN
X-Received: by 2002:a05:7301:7bc4:b0:387:4034:c9b6 with SMTP id 5a478bee46e88-389f63b157dmr1002425eec.28.1797058096299;
        Fri, 11 Dec 2026 22:48:16 -0800 (PST)
X-Received: by 2002:a05:7301:7bc4:b0:387:4034:c9b6 with SMTP id 5a478bee46e88-389f63b157dmr1002406eec.28.1797058095718;
        Fri, 11 Dec 2026 22:48:15 -0800 (PST)
Received: from QCOMk1gASIiYhG ([2607:3640:24:54c0:6d87:735f:e5c:cae])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ab3f0sm3643389eec.11.2026.12.11.22.48.14
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 11 Dec 2026 22:48:15 -0800 (PST)
From: <subash.a.kasiviswanathan@oss.qualcomm.com>
To: <netdev-bot+sinfo@kernel.org>
Cc: <sean.tranchetti@oss.qualcomm.com>, <andrew+netdev@lunn.ch>,
        <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
        <pabeni@redhat.com>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <horms@kernel.org>,
        <willemb@google.com>
References: <20261212063218.630945-1-subash.a.kasiviswanathan@oss.qualcomm.com> <179705745664.3307.12556074402269185082@kernel.org>
In-Reply-To: <179705745664.3307.12556074402269185082@kernel.org>
Subject: RE: [PATCH net-next v7 0/5] net: qualcomm: rmnet: Update MTU handling during format changes
Date: Fri, 11 Dec 2026 23:48:14 -0700
Message-ID: <000701dd8a04$c353bc50$49fb34f0$@oss.qualcomm.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQFZu7p3DCBC2Gyv1Q8fICZG0eplMgKlZBmhuEtmStA=
Content-Language: en-us
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAyNiBTYWx0ZWRfX/sc+vMyA86vc
 YEicve3AalO3hxn2T2fs7Tq4TUyaLQfiFJ7szyxXO6jgHTqjslxnpeQ76HoJGWuguSfO4DjwSZR
 ydKgyhqhi+GaF5prmZiTVTDgnMh2Q60TN+kqMNS/ZJgi8JvMDsRaVNU6Aj7CiiKzOHOIlVcEzxh
 5aXwhVafmhPx4CLaz4sxAVksBJeRf8E4LKF+VM3uPw4RpPVMfsYL6ofT6CBMTH/wUpov8eI1H1I
 hCo7sRvAPXnSpFrJm91ZV+E0oZN2vvasCYc32MldFUDLX2g61WMSTq1Bldn4HFdrlHDgqR4s2eD
 ZjovHUx+pCGyTWF1wsC+lsaXc44NTeC7kA/ADskbFt7qvUmeuxV+kD6gLJKjNtU4xX1/9rwFspg
 fqVV+9zrTYtMHdStLiJFL2UeFsAHEXU4RGTwbxjhW+IMnMoAFobKF85IpyKd8PwlKy/aAdwmNaX
 6Rw4qJ6m5rM9hQzEWVg==
X-Proofpoint-ORIG-GUID: VE6-B5TXWUDTD-t3_gb9sNMeTqXg9ffX
X-Proofpoint-GUID: VE6-B5TXWUDTD-t3_gb9sNMeTqXg9ffX
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1cee32 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=J1Y8HTJGAAAA:8 a=20KFwNOVAAAA:8 a=1XWaLZrsAAAA:8
 a=CG_4ueNEfuzfKVZALy4A:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
 a=y1Q9-5lHfBjTkpIzbSAN:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAyNiBTYWx0ZWRfX12oxowBl7KYd
 ksRDmoarYE+iRN23176u8CdUCBqcl8oLwqMiCwLdPLqVaNM+eogSezNAixt18B7+LP6YmW2B8Fk
 JknReQX4ZTQ5PfobWfF83yKOi35kZ1o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120026

> -----Original Message-----
> From: netdev-bot+sinfo@kernel.org <netdev-bot+sinfo@kernel.org>
> Sent: Friday, December 11, 2026 11:38 PM
> To: Subash Abhinov Kasiviswanathan
> <subash.a.kasiviswanathan@oss.qualcomm.com>
> Cc: sean.tranchetti@oss.qualcomm.com; andrew+netdev@lunn.ch;
> davem@davemloft.net; edumazet@kernel.org; kuba@kernel.org;
> pabeni@redhat.com; netdev@vger.kernel.org; =
linux-kernel@vger.kernel.org;
> horms@kernel.org; willemb@google.com
> Subject: Re: [PATCH net-next v7 0/5] net: qualcomm: rmnet: Update MTU
> handling during format changes
>=20
> Hi!
>=20
> This is an automated message. This series looks like a fix, but its =
commit
> messages seem to be missing some information:
>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel =
messages.
>=20
> Please do not repost the series just to address the above. Instead, =
reply to this
> email with the missing information, so that reviewers can take it into =
account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include the
> relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think that =
is the
> case please reply and explain.

The cover letter has this information already. Pasting the first two =
lines below for reference -

"This patch series addresses the code review comments raised by Sashiko
as part of the rmnet coalescing series. Changes were tested on QEMU only
and not on real hardware."

