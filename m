Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443212;
	b=CvZAJIH8eY5u1BmUp+PkCWsteIFNY08b0+nilwbPsHbddrEE5EUg5hzoUh795pfFI8Ek
	 7auduMXa+iSYQkci6y9HzL6rDuYhpp1ctEsvwf73H5k1pjSasPR6Zgks8MGyUm+9A6gvT
	 Clc34v4L+xG2AvMik4w59ePohyQVmmkZTYTo+TjQqQKLTTUd/o9NkX52/pOEq0TvYx+tR
	 AW9EgPfk4xaWK4kdanHAxtWx78hClW2Uq9b6nHz522HHIm4lxXX3seIVjRyErCB/O3BUi
	 +nx/A/cEeNY+Uj++EzKc7/qt1gdwmFizkZNL1QWW+tHes87oIhxQDjoqFJTK15k8gBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=V4nwiQMEr1g92Gq8l5JV7zuv0Y9RseoP+fLsj+JtU/k=;
	b=QramzCWAPfZpd9Blu+V2I/ofpWgom/5kvV+IDSmoJFIZKHh3CVRcGqVuZEa+nucbZhgY
	 u39PpkgkM0nBNTUNjjIa+B39ohdzvsLqk4e4yAjS9+s3XgU8PHz6WkEUj+bXAT9Oem0ZF
	 dcjXGoB9sL69dYdGVZ2LB1sCxzMcbl92g5OZtCb+n9RwRGj6xvYBVPQdWuXCifDqxNaNh
	 L1ZAPUcAX3ZkYe+mrK7XEXuk0CyRXDOr42oYs56EEAfysr6k5DUvI2hXwme4S0m+65C7h
	 tSPlPdiMOHFs/ithrTpXrFwC/ATyUV/JpfNgxMWaxX6N1r+R9pbTKBBwxnlYtV7uwbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RxykTovb;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 336E2606A689
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 07:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 336E2606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RxykTovb
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so2609155e9.2
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 23:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798443210; x=1799048010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V4nwiQMEr1g92Gq8l5JV7zuv0Y9RseoP+fLsj+JtU/k=;
        b=RxykTovbaSCObkKY8Th/M2sv6/QZLf+18m7tzOwQd8xo6Qj9fPJi/tp6o+apd6+4BI
         LKfisax2TA0JPs6UCDcqhgfucrRgf6ObuKLlg3heV9fz5ndqrnqyd7Xx6gCE/ndJW5b5
         afCwdOLIRq7Lvj9E+LrE+6IX5vfHQEA42CCjtqXzDciWrrYZIQxTuawpN3rHW/fN3dBy
         C9RsD83vRHD8wpiQZS0Xqy73lGothccKXbOwTyMMeEIPx7kLum+qx9qYsV40CexOwYvl
         oyNN69mBZMpT/USWE89whkKTqPYI0ACi4XczmXOHI7x0ZjNslUDOyRRKZ2wE2zGETeUX
         U2Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443210; x=1799048010;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4nwiQMEr1g92Gq8l5JV7zuv0Y9RseoP+fLsj+JtU/k=;
        b=qa9MCBH+DCVeYTZ8ZHYmFmIFrV5RhNybG5vxuRX69QJdFRe8FdEGkyjHmaTCOjGTje
         1/sAx5XYKCnL/Sy7ErnO8ZgyQ0T4/46nm1hsVVF1H/oPACsOheTTygu/ZzF0DTLZaIGX
         g68XAlq+h1FGuKQ0aetYhq9CE0ijbd1q1UlmxdKz8GWjCi1KCJx8rBG0LEWoPUPe/BNl
         aZ4s/9lr+A85fLweYIFw8PZRqdvRl1mTuk2T1k+4nRxhf2y5uofoVFoasp0pYrYgsvgy
         gFe5LS//+IU2xHcLDniJmMwxd4+lu1yLHK3wXRXnb5ynLNfxEtmYCSDrO3NB4tiVeLvD
         X/Hw==
X-Forwarded-Encrypted: i=1; AL+hErH9xbqeoBscSTexvHNqnk9NkK8aqN2Xo/v/70UVLvj8m8tIAIYq0c8fjdbQwVhLoPovDcVgSeo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfF0zhjby7PjPfkiHMOJ7PXiPGrRWkS7CnjMpYuaNod/bluk4R
	MENypEAheAhUHXuHmCq6DkMYgb5jxuawr+vGkk/wS69qHbP4VFg31amw
X-Gm-Gg: AZFdTZe3Pb7u/FHPePeFPixWH8B/ieTPKJXHVAf3Hu8pgWxbxNRBsfdcPCZCaTDP+i+
	3eKvns3xgZXSsQt5KH5wyma/jKIJrQV111cqgJaQQKFTLun0mciWND6GS8oeK5w0CZBmtOceBcW
	7Io1OOhC3PbtuvVHr24KhQ8MfDYF5XqJNuME690geSR4tyke8J9OxXd4WCNPR9nTOkYl3/hDKis
	1+N4VmZ19bKT8DgHjDe9m1t1PCXEgpcNQFM6jBGHSa0u10BjARxuH0vJpRmAxo5f9qyWeJyphH8
	HigLUI/mtpUfvfXLlkzmvbApw7Qmj778SnF7AL8n7uRqPB3TqU5kfa3mVEkvJRbOB2fiSNOfAF+
	LXeDPvL35FY9IneVT3JZBU8w9rNmED+L2UWYBmqqCyIXYptKpsVWqKXPKUNLqK/c5yFQrOjGPjQ
	219ZI8Cf+/TT3xD2u3aw6kAOm+1wyyeKpqDkdae5h3D9BiLivgd2EpT8t5Uh3VPJpsQGiFo/xg1
	kkKD6+0ZUT6G38OF0hC8saB+1N3EDEyK1RjS1v2CMTdmp+HTyKWiVofOiU0rNXgXneMThmhZurJ
	68TA55r+1Gpul4nE1X+n9wOP2UVJKzqMcA7ZBKE0gaQoySGOrZaCfLhC4Tu90PUzRTzf146AzZc
	pzaJWREm1SGW+xDTHjvdgNyRAg8HUmX3/KqEymt42VIUxcmTC4yi7ZoyVbnykyFFnfwgIoqYQPo
	HWVXs5erbwyEfAkDh+7cI5F5PV8RbNS+AVfyhs/apVREY/FxJQX0YQNy2lLzY5l41M4wzqeVT2O
	w==
X-Received: by 2002:a05:600c:6287:b0:4bd:9759:e14 with SMTP id 5b1f17b1804b1-4bdcf85c5cdmr300124905e9.4.1798443210512;
        Sun, 27 Dec 2026 23:33:30 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm785160915e9.3.2026.12.27.23.33.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 23:33:30 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Tamir Duberstein <tamird@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	STAR Labs SG <info@starlabs.sg>
Subject: Re: [PATCH 6.18 0/2] bpf: Fix missing zero extensions on pruned paths
Date: Mon, 28 Dec 2026 08:33:29 +0100
Message-ID: <20261228073329.52705-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215-bpf-zext-6-18-v1-0-d32a88172720@kernel.org>
References: <20261215-bpf-zext-6-18-v1-0-d32a88172720@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 15, 2026 at 01:02:55PM -0500, Tamir Duberstein wrote:
> Please queue Daniel Borkmann's two verifier patches [1, 2] for 6.18.y.

This series also fixes wrong results on 32-bit MIPS.

On 6.18.68 in QEMU (Malta, big-endian), the JIT and interpreter
disagreed on 214 of 3465 random programs before this series.
With the series, they agreed on all 3465.

Both kernels included the MIPS JIT fixes from 7.4 and one more fix
I'll send separately.

Tested-by: Josef Schlehofer <pepe.schlehofer@gmail.com>

Thanks,
Josef
