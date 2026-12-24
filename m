Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798150000;
	b=iTXla8zN34ugD3QgPQ8RnlRXaFKMfoPZ/c90csq5BS9FtXgrkk3Tajz4j9wCZPv4/ff2
	 ebDyQcLsoAXLA+oo8k+zryUtAkSeSia+qfBwZaE/QDbvuhvtk6GE7alPw2a0Yqp4ciKgQ
	 6NhR58rawzvheTPwQfN+nVc4xbs6Cn07yi+NpyGlmzxrV69i54d5RHF7SjTCZu/rkpOU0
	 6AO2B7DBl8JzpnT2rfwgPh2ZmilrUTpIFsklYGKye6RZFV+scTJ6m8Gm3sgln1Q2RE0I9
	 5nlso/2guWssCqfADGg9Ot7/tyAhMiInRigXxn8K0PoSsMX/jrqBC12LZOG9Q0BVtyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798150000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=wAuqqzyLvork+oXEMoLo0bydXUJIGFvi7vydiwNXfYY=;
	b=M1sinCDueTphsb8FkQ2PYy7J6qRwM9ZHVspXTuRTCrcoTO3nKMolsmCQkngl7Olz42Np
	 GM9z4QPr8/oGGVgrfhQr0h612Z6cssedT5qB3AgBotN22p1H8u5vI2WGjV5IyS5iCKFVi
	 FX78YwZYW0fbJ+4j4XjqmeOWTnI4DAKTtO5CMz68p0ItQqF93QDtGODQWSJcj+q6wYLSa
	 TU4ZfEwaBvoRwOfg150jBbEpRk70SD8riZyrexulW7B9Uz9PXnfzRn3lFD498RzTL84dS
	 9ACA9XYEkESQYaoZefrwPh07sAa9sn1bNO+y8gw9HbXtlLUqcNiRFdw0ZtMS4mI6PUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=VPcf8LIf;
	arc=fail smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C83606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 22:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C83606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=VPcf8LIf
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-681d7999c8aso2435150d50.2
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 14:06:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798149999; cv=none;
        d=google.com; s=arc-20260327;
        b=FuzybrS38PEQw5XsqDmC87hqlwvxXiaHExrkQeiR1GcAgO2Ntg/94HvUkbADa9RJkY
         tC3N9OLHe/nfpelR9rvl4cfXpzFpNYZHP+exTxrNfuKHcaol39PSoW4q9b1vB7ViRLB+
         EfSxwUMPLPZEn9ql3B1AOqfbZfu9wGrYUx6MMQe6x0lxmNFbGst11Qd718KeQgzh+Ci4
         VLo2FzhxbWYLc82pUYd1ej66AbYEBQWKZoCroZ+Qmb1/om0JA3YOA/tTU1MgO0PEZwRn
         Tas8cnAIXvrBycwLdQBHSSqp/F9vSdoOcRFjbNsTS1dkUkbYyM0BySI2jqaBhTkkZNOA
         RCPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=wAuqqzyLvork+oXEMoLo0bydXUJIGFvi7vydiwNXfYY=;
        fh=pIaHe8uaQA0+kakIo+tSz40Cdg0DZ0PXZ01BqI/47AM=;
        b=gEEl7A3i9U0V58LsTfsScuJET5RilMn3zoUSTMCwZbsppLRWW3l7b9jU0cftRxCIBp
         Ph4XaZPCaEJS7wen6bi4UvpRRJrsH3kQldejfHyBLq7flNRENhkARFvgk38HQnd1Mi2K
         GUSPxgunh6uauExANhX9auLxkyWVJPCzAPA585xusAWbwhjxheCPEFXJWlj75m8oJu7w
         YZQwYxoJvQJ0reAmNfSAV+bs2woWLz93EeQh/EkaIdC80a7Af7WNB3VOLpvIUhryKl8m
         FrO98MHm/1VAqkKMFGmf82QAwdodh+Pkr0ssqKpo/0wbGZHXI+LNXLoIImTetSvLDjUE
         4GMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1798149999; x=1798754799; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wAuqqzyLvork+oXEMoLo0bydXUJIGFvi7vydiwNXfYY=;
        b=VPcf8LIforJiiJzAg47rxNeI8UWFFa+/T/PqYfhBVifWrU7TCt4E/6mFpw5X+/MENK
         3HmnfAPd4aAAF/uz4TBvAwGe53tx4eBM8r8MN7czZyDVg/PzkBu0BLoV8xgHNeyC5rlK
         dMaHKEgHUnHjn3QuBDJUJEQcJMBNrsVD9oOes=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798149999; x=1798754799;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wAuqqzyLvork+oXEMoLo0bydXUJIGFvi7vydiwNXfYY=;
        b=qsZj2BdRy1YQV+FQDIlXimnxBH3C8RULC4TOzejnUzEy5v4/pMLlKWPUuuiDcV4NsB
         cYk3YbO4GclqyaHpqrZgOf6Y8r5UuoJzW7G8FpmNX7aw0Jk5S1Qqjj9UXclWDyX3ePg1
         uy9SJO3eYGvrlaEzvZe5it1wBIOO8q1YYsuPtqxkTqPnPGKFygy3CZEEVn0NAChPD2+t
         G/BPUgG/b+od38uY+gsCbs4djBbTGmVEgxq2dxMo7df4WjanmNf33dEb5T+tLR/iAzOT
         qxxrGHm1kAqPKyYjmhgl1BBrbDmCX09638waxfay3qmihKCjqSxPJm5kJGOmFsezkhgo
         NW1g==
X-Gm-Message-State: AB4q+uHr9BGRmk4HqC/A/ANQXwZqwtmrijrdywHhcxBcN8FKdHRhPONI
	n3yxzJgIFfVIu3AMId8IKrL9I0pYBolptY113dwHQt/uUFn/QylBU3hbUQije+VNYRxxwwug0M0
	nMckDVFRmzDjOYQRZEYZq77b489Te4qlEKVX2HpRxmQ==
X-Gm-Gg: AZFdTZeZ4LDa6dVMAaKGVedMRNVh4W6UjY8rjtHc4uTnQDdOv5S+asovnEBKperMIgG
	BKlwOf/LUZ1w+MaVYMPvz6CEoj1kfvh+EyLCYu8TlZF2SAQ/a6Kx8pdIma1TQs6c9BIytfxBPvO
	mqBvr7DNyUECdi5Te2gdmYYrUAlSwMdTYTpNsyRjpT6lQS3JnvROe853bcrFBbiGUXQKjwTJUhn
	ZZJF3v4cjOG9aPa0V308uY5U4sZW3tAusGo+0AmGSh0vzlKNrlw50ml05TLX0vZhX0mSEp/XwBF
	YtAYhelKBjSgHFkwmFoSWjKMz+FUHc7jxUMcBPxIRs8qMhpEq4BLIiNCXCWQQjJ9qguszakKRB1
	bBCzc8YcCXvzUixgToFFpLcHEXIefe0uLvazyND4jrzla0IH3czObbMPwTbUkTaaY8JGlL2jRPm
	MIt3Rhps0bmf+YSGdU/gmSr6TPUywVgZ2GB6qXgT/Wr/YBkvYy/yf8GHaQcYvaed3kd/yg0iTRk
	dW5FmrT5xsAQP84eUJ1HkAEu/yTTpJ906WAHCPA/MI/x+yEfM8omOS+Xs/S5OsU/6mBeCXUUR3U
	ZB0=
X-Received: by 2002:a05:690e:1202:b0:67c:295b:a0a2 with SMTP id
 956f58d0204a3-6820ebdf884mr2603286d50.127.1798149998503; Thu, 24 Dec 2026
 14:06:38 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 24 Dec 2026 14:06:37 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 24 Dec 2026 22:06:28 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Thu, 24 Dec 2026 14:06:04 -0800
In-Reply-To: <179807827216.179043.5400848708747879315@kernel.org>
References: <20261221-tls-peek-rmem-v10-1-8536984c0308@certik.com> <179807827216.179043.5400848708747879315@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Thu, 24 Dec 2026 14:06:37 -0800
X-Gm-Features: Aa3M54qboVYIakqGeJ-dc4mKp_RtL9OxbLcLt7-0G1ubuJqjNIp_EXxFX1IPK6c
Message-ID: <CAFaZ9eq0EpQBFeX68nVXLw-Q3Tc0KAU=ZDg4avZAC8f1nx0VHg@mail.gmail.com>
Subject: Re: [PATCH net v10] tls: charge decrypted records held on rx_list to
 the socket
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org, 
	sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, ncardwell@google.com, 
	kuniyu@google.com, vakul.garg@nxp.com, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, matttbe@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 24, 2026, netdev-bot+sashiko@kernel.org wrote:
> - [High] tls: NULL deref and UAF in tls_set_rcvbuf() during
>   tls_sk_proto_close()
[...]
> - [Medium] tls: int truncation of wait_event_interruptible_timeout() in
>   tls_sw_recvmsg()

Both are right. Because of the second one, a v10 peek without
SO_RCVTIMEO never resumes after its wait. I checked these from the
source, not at runtime.

Most of the findings are in the repeat-bound wait I added in v10, so I'd
rather remove it than patch it again. v11 will keep charging the rx_list
skbs up to sk_rcvbuf, with one forced record, and drop that wait and its
SO_RCVBUF callback.

The cost is that a blocking MSG_PEEK | MSG_WAITALL which hits the limit
returns a short prefix, again and again, until the data is consumed or
SO_RCVBUF is raised. If you'd rather it kept blocking, please say so.

pw-bot: cr

Thanks,
Dickson
