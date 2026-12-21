Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797842068;
	b=XrQalx1RN0T5HK/a5vQbYYQIoXVRMqUyLHfEMdKU8jKsE5Y/xTGb+2Xo1M8Neo+w+ZyF
	 9QeWYhO45SJEDnshzcnw29Giac+K6d7baxXSolbJx8LWrYCkD/T39CttGWxoPP/hMjNWA
	 CYJ2oqPUYXCN8iBxwDoEFHApTTMBqcR24xIUqzJH37REI5CCQVN3lk1AjpGL55cheXTeM
	 ZKq29BenYuWEfhJbugoP1mG0d75Ij+MNS+l6sxcBtyfL84Cgca4igRf7vPdHaUCiBxMk8
	 ELJGB3814z30nIcfYCX1nYh37QUuBDFQp6TDZsXce/G9I/blXL86NePXTtzqn8acuAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842068;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=;
	b=xi+UyUAt5eEg1OyBHxJzYJyx7fQ2Rh2/bGYtyRe6J0E26z7P+ZsJvcFi+EjemgyHREDL
	 4zy/e6XyEOcOq7VrU0XXY94pa+RQ0z65wcNwrtU4z+SCgcUt/iF3WRg0o6zvcQhHYpEo6
	 XzmhCAvTwlqcvdWcHEcj7GO89nWQ6/rBqDcHYuVOfITtjbfmYyk2Wr1xYx8L3xtOiXWya
	 F8oWhQFZrCQYeSIF/MKvx26iZowU8N/0rilLk9SPAYY2TR63xq63GMbLc3nWLZVB2vbuA
	 M5hpYC/KGk/0in2qYUdepUaiOo5sZa4k6W0NUi8iq+ZMD0LZjDil1Qji9LmE9eoyhOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mn+FcWZp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T6hE13X6;
	arc=fail smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4997E606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 08:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4997E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mn+FcWZp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T6hE13X6
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pDcQ1846847
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 08:34:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=; b=mn+FcWZpKGG89Wne
	rLXfPRM+FiQDRlH/oQOdsi725kZ6c9UPv2neMDuZCqMfwiQ21IcwSxYKZQ8NiLi8
	av5BBlwZkXiVwOguX/uQh9yBpNGiN31yQiNklmDVCG8jBP3cSwwBhZVMfh1CJZYt
	G20xt6k7Ec6fx58q1s8CtY6olgKzGYOjiYXByF2DZD7lRPsQHQ/qlIeKZwRWVEpM
	M/14kKtPpo7cuhHJxTInNo67yaWYL7/6irh1NhzhaNp+ItBKBRr4COj4UDKWBrBI
	k1lrI6tUtrLNq9sI3rw+wip9yFIcVyseQaKDouXKaeCPcCiVXGxT6Ryfy9X0a8AJ
	gBlyDA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8cp3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 08:34:27 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95275a70b81so248519485a.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 00:34:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797842066; cv=none;
        d=google.com; s=arc-20260327;
        b=kDR+0AiF2g4bOC2RzP50x49NLVFoWkkMYwKIbsmL4Nl1t02fq0OoNTv7HBQOvmD3KR
         2xhrD4kUZ/QKLqeav2I3ZcFQ9LSX6Vu+xNA8by+HmWOIJ33KMsRRrFecLMBgyJmkq+DK
         Vm3XthDccV4h7y3K0HkMyvv0vmNJFiCwog48iNjzCUB144hoP66JvV+z2kjFd+DHTJy5
         o6vzM3wZ+uwmvVqfyCoDQl/94+SF8rmEbn4eIy87oXvbYD1TeSCdDTUnN0gdL39V4ugm
         6wjfXooaJb7NrdkJ0EoLXL04PIs4iq5IQPlR02RW4Wolxzj9Qu0h2k1+wtq+n9wxM9UX
         MLyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=;
        fh=ifYG5z9D/p/k2RZmp3CaxPyw6a2ggF+sW0XnYLihc6w=;
        b=Ev63V/TVyLhuSs6k25hznf9ho8xNoi5BXYCETx9mUw/WG7jp6OhZ37PTfXTO1i/0HC
         MZfX/742YAlxUDB81UfpW15onz6o6NqAytPuDEerPz927npmCuPl9Wc3vjIHLXvhj+Z0
         LdSwQF5SZNuqx79f+gozW/rY6ltdRcGbWkViEez5SLa6dGB2PnU1RqUPtzBhYQ7iit2B
         LMK0zFT6piI/yy5PiRor3RcNCA7K8j1w/QDmy6uCGYm8zK0IHfIFhAjPJOw4/Ankjl0w
         2YPmY3dLBnjcOwb5WdzQXXkfqZytGqNqPF5G4SeiCFu34wXNJ1c3IuiH+dkeN4u2vReD
         TjvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842066; x=1798446866; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=;
        b=T6hE13X6DfrIPJJ4yra4ROhG6T0Sds6MxWtY3lEc0roo/ZDtysyycYWlIksVB9s5es
         kMpfElvb3oIgEIz5NVApR/oEv5K91peLp4c+ZPjEIzboujJYtwQPKT4QK/bPneAbSOUV
         ZgMNyF8D1IcyUlBhq8cGoI9BrkNE5I+X2hLn5l9gIBHV/T/ZfAMtRxJF6U5y6SaTOK1v
         6zw0IbHJEOL8Jgz/CdDQS/ZV93Vv03jRtbJ+tpvPwyJceBqkbq9LSHaummbSuGqeg1Qk
         sOYqZic7X4mui/5T27vAITPlOnXZcHz7v/ejBPI0reNxJpNm1V1hZUtNTS+Trn7TbiOG
         tNEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842066; x=1798446866;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=;
        b=wrIwSMJ7SABmjVMAr/q/pYHhswHctAN5oKG4qpp/iVOHF2EXTEvg5skIhaoHEQKixA
         KVuv6j09Azxak7pgSTQteL6Py905zeHo+K1hfpUEFT7cQu8WInH3Hlpl8F2edD9uqUUE
         XM0MtCEToHh2LKLCk4krhyiqQ6aC1eQ9Y8V5NcNIeWHbKJJ+Mkrf7Iyu6OKUFG9UTJJl
         t1HzOO3QwHM+GQam9OYKwo7BOroV4c32j50LfXwNpp/5QXS5w566MJQwFiECpK59I/vG
         n7vGVUSs2Ei34rtg7WlRr851btRuAxvdYzc4K/kTOBZ4EPXYDoSIwrJx/mTpeY3diCF2
         6YwQ==
X-Forwarded-Encrypted: i=1; AL+hErFHXHIMtqV68n3ncYx9kbjOpSWNs6TsmGo5CyAKZXMsVIExFny+kJcBxMqR/gbJ+RQnhrlD1ck=@vger.kernel.org
X-Gm-Message-State: AB4q+uFd9ZZFgTOAA6gG3uI9Pm3ukrpJ1O0nqFmW5X35PLyovLOEqh3y
	VErWWCJRyJfKvGx1YRANb++jesuCXb7fXGBhOEjU43U+EoiPgYoMaSfzCJnp9uTirtJSvx5sRVO
	iJbGOj0vOgfqwcsq93cpOQSYGoI4ifXhCt+gsbABlpPkv9fsXQ0ELDXkR8FH0a8zz9WHJAqYxEi
	aBwsQRGRB2aV3sUStj+g0z02FhGb46VdyoOw==
X-Gm-Gg: AZFdTZcEO8nwmZAmLY63lg//i1h6p150wb0TF1YCEc6Y5IjV0AfW6ZC63aZIciOJOAP
	l5BzUnLAh0HmP+lW8ufPnWQywCICRqV6bj86o4awyfV5HlKIiOTq744zafJOIU+U5KtwMMAxUKN
	cwfNq7ajTph0xOHjQ5oOJlKZLVbuA7pgHZGr07zNWIj9GJaiqB07KuFFAHCDm8N6JTM9L0JP8fv
	24aU9SVAMnl9c22AYMzRLEML5GrYEf9+StOYhfdwW+QHk0+Vi+XjkEKSGmLLpTplHbgzI3xZqKN
	7K4Ts2vYv2pO1X9HhLaBX++vc0eOWoKDYDbC+/4=
X-Received: by 2002:a05:620a:2989:b0:94a:9a16:e3e6 with SMTP id af79cd13be357-951def4f788mr1188936185a.26.1797842066407;
        Mon, 21 Dec 2026 00:34:26 -0800 (PST)
X-Received: by 2002:a05:620a:2989:b0:94a:9a16:e3e6 with SMTP id
 af79cd13be357-951def4f788mr1188931985a.26.1797842065909; Mon, 21 Dec 2026
 00:34:25 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com>
 <20261209-t9xx_driver_v1-v15-5-14d1ca382e75@compal.com> <CAFEp6-0n2EZFjyZEqiZgXGNARJYdyNHKto0-y5aPRDPFsawG7A@mail.gmail.com>
 <4e54025ee70546f39babd5004ef03f1c@compal.com> <3c149736a33c4167a79f7075c0fdbac1@compal.com>
In-Reply-To: <3c149736a33c4167a79f7075c0fdbac1@compal.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:34:14 +0100
X-Gm-Features: Aa3M54rIL9AD0hHV-gAv5hg4-D-DSBgBPk92kY-eeR4Hq-eMvCiHq1lY71rzobE
Message-ID: <CAFEp6-2Qwc6VNKjCSDTVG6u4d3Fr6OWaC-w1VNgjiXNWgcrNsw@mail.gmail.com>
Subject: Re: [PATCH net-next v15 5/6] net: wwan: t9xx: Add FSM thread
To: "Wu. JackBB (GSM)" <JackBB_Wu@compal.com>
Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Wen-Zhi Huang <wen-zhi.huang@mediatek.com>,
        Shi-Wei Yeh <shi-wei.yeh@mediatek.com>,
        Minano Tseng <Minano.tseng@mediatek.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        "Yu. Robert (GSM)" <robert_yu@compal.com>,
        "Chang. Jeff (GSM)" <Jeff_Chang@compal.com>,
        Eric Dumazet <edumazet@kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
        "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfX5M3O3JUIpU+R
 5cH/9BXl7WVX4oqQhDNR+Y+lWEHL68Gbe/ZpgVfp/AEBQ0Cvj8wQ5S8ObMtEkbPuxFWfJ1sSf4C
 JzIc+12wUe9e03YfrTO55rF630Wo5yw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfXy8qZkMgPWMnC
 ITuK/wcBFET2E3enbUxXlrHQRYEuOYm/xzufJFMZ0T/I2ezxbcJR+kq44CBV0uCkW0OJoNg35aN
 UbhalfTsbLIKyURjKmMj66GfB8aR+nS6zmLnzkfcZ+aUfLkfk9nN13FTa9E2yZRx7zjF6N8xjCb
 iGa0cIxkriBwtBzOUlCg32UG+xSLR0JElkHeAdyB25zbZ6q5Cb4WxAPtg3pjWlTQjNOBWn1faVJ
 33jKwls4RYK/EfP12sp/pH8EqPfKLTqcSOkax4weqvdp2WT8uqvmJsfHke8s7RGhwc3DLhqtNw0
 tJ8/FfPTBXoOBgIEBxXH6nuaWMTio9/aceMVFI8bWkv5JljQns46DbFmAC4LdK/cSBD+MQYMzwg
 hyXaoUJBPpEQWjCBff00NzIkJITgZ/EWCgiv7z7j1DvmmC/6IJhuUmanHomLwWe0PSRTwoOBUIY
 KNgx9bFhj71nJxl0Gqw==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28e493 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=3D83DlupAAAA:8 a=ki05GnRKlmFDKk88b7kA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=LLo2LcjZcqwTTUQ_I4Ao:22
X-Proofpoint-ORIG-GUID: 6r0XA1fFRHk_m1BQKwyfoYrWrXSzoaan
X-Proofpoint-GUID: 6r0XA1fFRHk_m1BQKwyfoYrWrXSzoaan
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210023

On Mon, Dec 21, 2026 at 8:06=E2=80=AFAM Wu. JackBB (GSM) <JackBB_Wu@compal.=
com> wrote:
>
> On Sat, Dec 19, 2026 at 9:25 AM Wu. JackBB (GSM) <JackBB_Wu@compal.com> w=
rote:
> > I assume I should address this in V16 by moving all the information
> > intended for Sashiko into that section and keeping the commit message
> > concise. Is that correct?
>
> Hi Loic,
>
> To make this concrete, here is the shortened commit message for v16:
>
>   net: wwan: t9xx: Add FSM thread
>
>   The FSM (Finite-state Machine) thread synchronizes the actions of the
>   other modules. Events from the device or the OS are appended to an
>   event queue and handled one at a time; after each state transition the
>   FSM notifies the modules that registered for it. The states are OFF,
>   ON, BOOTUP and READY.
>
>   The FSM also runs the HS1/HS2/HS3 runtime feature handshake: when the
>   device reports that it is ready, the host opens the control port, sends
>   HS1 with the features it supports, parses the HS2 reply and confirms
>   with HS3. MD and SAP each run this sequence, and the FSM enters READY
>   once both are done (MD alone on an MD-only device).
>
>   The other modules follow the state transitions:
>    - the transport layer is initialized on ON;
>    - CLDMA is brought up on BOOTUP, which allocates its DMA pools and
>      workqueue and registers its MSI-X interrupt, and torn down on OFF;
>    - the port manager enables the control port of the side that is
>      handshaking on BOOTUP and disables every port on OFF.
>
>   Registering the CLDMA interrupt is what makes the TX and RX completion
>   paths of the earlier patches run, so this patch also adds the interrupt
>   handler, the recovery from a queue error and the quiesce step that
>   teardown needs before the queues are freed.
>
>   A modem that resets by itself while the driver is bound is not handled
>   by this series: the device has to be rebound.

This looks much more understandable and readable like this.

> The removed details are covered by code comments or move below the
> "---" line. If this is OK, I will do the same for the other patches.

Yes, that's fine.


Regards,
Loic
