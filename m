Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941988;
	b=xtVvrwdmsGeyB38Q+Pz+zD404SpxVHpttdtLAr9spgLn4fRRPDIYmhNQ7lgDIFhI3I68
	 tc/ME7JGsvTFiHwLjoC5yUseXBjF/bLicGqtXn1EQf1Da5sTPcmp8Gl5vL1zV6S+tNtVP
	 il1YUCkql97b7qrVEPJ8XAwzR4gze39e/OTte2IJo5mg7ED+5PtobZXfGgp3FqWeWb8QN
	 jICyTGC3Vi1vtHb6o8YaCv5w9wyBwDiC/XwclAnXN3477F8JQBgjMf/A/QsayTb27s9dr
	 RZ+MtkADPAp8eSEO/LN5w5CFf0bWTmlzCuk830d2WzQkTF1F8rCRU6Wrsuj+OtJU6VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=jT9d8bILdPfdnQy3nzOhoROA61LgFNOqlAA6FXgn/60=;
	b=FaqrYLlW5s65OI05pSxozHJrRUeDZdKYCPc51DStVe+Dg50Qv7TS0Zp+m+nLJE2uZAJF
	 7qWpi3OGS+/K44X+Y2+dfbXkAnGsO3Vv5V426DZGnZvzi5Utd8wY9y6pZms10TnXgjezO
	 gcBSlBGNz88IAhuPbsr0iJrMCx7sgsvtxyKpoLnMf0ekpLZ9qSNwuEernUfPFAgA98D3Z
	 07YVP+/M7ZCm5wESW+RdD95YSoQVSNaYADbolsg4WZVfUHgTBEeV8agRNcLtwh1sQmm7q
	 sbRZXDTUOKW2dJRHKHT6qjv65I6gzM7evzVO321XRnJRanWGVfqqS0AZlFjgvVSMwMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oa1tzdh6;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90A9606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 12:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D90A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oa1tzdh6
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5607935b21cso11871171cf.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 04:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941987; x=1798546787; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jT9d8bILdPfdnQy3nzOhoROA61LgFNOqlAA6FXgn/60=;
        b=Oa1tzdh6NnAwg+xHnbH1AI43x/Rt6oZCK2k9XrNs5qSsQ5WcDiyMcBpxSOIJjmQKw1
         t0Tm6Cyff6sLC2RlMA3uyD1ValzghrV49krRWeCQTn+8u2ajJohi4vq9uecy0vAMIrci
         i84MbBWIvYn2lUgSYfVwO0BXYZoT/DXXPu41OT5nj5kQna1cVx0fsy00Ze54bia5LoTA
         DOCRTLuiob3afQs0BaH9GTn7RBc0+1Qu2m0s3hxLFemO2/HTcEwzs1rEGladIq1YsbVA
         VXkjcZgkXew4Q7QzH2iQF56i0wU9pJj6iRFLHYF40ckMXYO0N8gp/bWLzFpt4S39NUus
         rGMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941987; x=1798546787;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jT9d8bILdPfdnQy3nzOhoROA61LgFNOqlAA6FXgn/60=;
        b=eKY8Bt27pQUjkW1fcxm6l/vS/YT57nOpGBAInhZpfnyfHir4WrBIFbCA4dFlC/o194
         ONM3PnFlWaBL+2S4l2xezbiMxlaU6Tga5wJBZrhipMpE4kQWvoBhuCpdgHM8EL+Ygn1Z
         h5BfXur0yNUtivUUups089RucsKF2HvE6K5tFnYekgP2gvXkatzygZ58Q4O8Xhhl59Lt
         o4+7M7UPVTbYbKQw1evNLC8F+Y5vuA3us45VSLqJQJ1rxCFZ0hDquQ6fhdpw0Ebx3iOW
         J0cJeHUoIEiEh28+2xar1YfMXbw6yfLg8k9F7xxGx/XrEWcQe4iVg5FnJ4WWCiVniWwN
         gJFA==
X-Forwarded-Encrypted: i=1; AL+hErFketTj5cGsUKsC6kTHaGjwd5JfwetV7+RmUNbD7DMoTNzoPpFW4yFsRBl4OkqDfphMbdge4vw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiX9Oo4QROWXuNdjap5bO21lJrgwheythY7OJKiKoWCt063+cB
	HLAWE3nx7TVY/em/+eF33Tglf1CyBVk13USuLpaMCCRIxY3idaL2xyOF
X-Gm-Gg: AZFdTZdQesjZovyfpG8ezFVRx2+e+iNzWdtfmTP7D+tx+aCqDl4EARHYMB7cI0Vlv3E
	Y3k++D/Nit58TNiula7CiWqAjuQIHGfpn66+Kzo5kwvHwRsIkoA4q2Qm4jDDkSKZinhBpXXk8eK
	F0/URjVNH0hJ8aSIVZLUsYel/K6urlhEqp3Q6gpKXycOcLa3oaVelqjX66EKz1ozuJFCjvsyKNg
	/6DtkQT1ABT+da+i4Rr3cNTwt87Lnju+lHDiunPEFjI0QibNob/yN6tkhOQgtb+0FSQ34ybMnRa
	WwjrdrSldKqeYjbNOvvSBW0HFv485ZxyR4bdoUK+dKRQnb/2DnWQckg02V2AHG5USV/LORgqnqJ
	sGWkF31Ndh+krWOGe3iUplScj5B7U+urfwKquXJQrng9PO6rmGvgQSF14CPevXRyPtllSBQfmb/
	tePjupAIOvaWsttAyWTTpHNcPZLtAjFjpWi3xwSgG+sfAwhLb9S2Ns1svjBiLNVsaiuBDueU0/v
	lry2g+nr/3T18hF2XV+ElYTs4Ifqk7eaa39iXp05UbNfwHOq/rbY2DyFB8kzwicwbDhzPK8OEUB
	+yby+GTt6G0I+UbGYWA3XJywf5SQKzzZxxexosC65Y2SeB6ygDiJXR9T
X-Received: by 2002:ac8:574a:0:b0:560:7ca5:e465 with SMTP id d75a77b69052e-5608f478b0cmr27203361cf.31.1797941986653;
        Tue, 22 Dec 2026 04:19:46 -0800 (PST)
Received: from localhost ([2600:4040:9399:4000:e553:72e5:7d37:c7ef])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a4cfcdbsm89370431cf.2.2026.12.22.04.19.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:19:46 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 07:19:45 -0500
Message-Id: <DNR98PK7GKS2.D2FFQ4NOF03Y@gmail.com>
Cc: "Bhargava Marreddy" <bhargava.marreddy@broadcom.com>, "Kiran Kella"
 <kiran.kella@broadcom.com>, "Akhilesh Samineni"
 <akhilesh.samineni@broadcom.com>, "Eric Dumazet" <edumazet@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "David S. Miller" <davem@davemloft.net>,
 "Wei Wang" <weiwan@google.com>, "Simon Horman" <horms@kernel.org>
Subject: Re: [PATCH net] psp: restore psd->generation when key_rotate()
 fails
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "evangao.dev" <evangao.dev@foxmail.com>, "Daniel Zahka"
 <daniel.zahka@gmail.com>, "Willem de Bruijn"
 <willemdebruijn.kernel@gmail.com>, "Jakub Kicinski" <kuba@kernel.org>,
 "netdev" <netdev@vger.kernel.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261222-b4-wave1a-psp-v1-1-d4cc416fc89b@foxmail.com>
 <DNR8RS40N8UM.2I3NBC5VRHPGS@gmail.com>
 <DNR8X76CIGUZ.2WSDS1O0HTSZS@gmail.com>
 <tencent_DF46F7405DC07220B277EE6E77DB34948B07@qq.com>
In-Reply-To: <tencent_DF46F7405DC07220B277EE6E77DB34948B07@qq.com>

On Tue Dec 22, 2026 at 7:10 AM EST, =3D?utf-8?B?ZXZhbmdhby5kZXY=3D?=3D wrot=
e:
>> Sorry, I forgot to type: this could probably just go to net-next given
>> that it isn't actually reachable with any in-tree driver.
>
> Thanks for the review! I'll repost it for net-next after 24 hours.

No problem. net-next is closed right now, but you can repost when it
opens up again and keep my review tag.
