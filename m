Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765259;
	b=zQJXOyvgUIf7uMp3NRTfyhuQ/TVZy+Q6FSQ+rRAvN8v4XUnjwFeB1+RpwzzAwHzsi0q0
	 lrpWgvDCz6k+Okv1S93z6HZHPQ9Qwe25OEyQKj8nvZHYhI3OUtqiuerppHLJCt8XIZaqz
	 yKwk/wN7X2nGBg0D2UwmTL+zVoMfQLMQs2r8H1+UYATEcEZk7dVv9AuwmPNOhyy7macov
	 ofOPvveuk7P/k1DeOxDsK5IogFZGKm0wFisUqFQIiNn6hC70aRtEmo3NguoW64IAaI1qg
	 PhUe0a8EPES/S/yeh6/R6B6cMfL174QV6SaL4ACXIfenReyRjV/znBNibwW8fZne8dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=E0aHxPBHXFINElM8ZM0uYq34egtkwWgibSFIjdkUapg=;
	b=txorJf9mzEYYYA9m0KPA4/icSiYtHDLP+R3SLHi/at7PskAidqSr8RR2akTxWXavX1Cq
	 1ETc9Itv5YpGKa/l5G98NwGLixHclx/DRvHGaGVVmOvDXX3p6wjITd0FM5QpdbVL83/sV
	 3G1JssQlfC5giii+Ji39Q/CO50su5dIXQHJSQAdqw25mqzTakNbiO9wxRKWiCV5ON371x
	 CkFJjKwLPU6Y6C/PCQ/88tRxrTvhxp5+5HrPzElGrfKKJKPzTRLy2Sz3ftE/JvE7oOd07
	 P7CoQt3GjEa/ykkYbNlbbt3D/75nNMo6uMXZf7274ReCjDZ9aqPWxVH9ur9V1/MaReQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=MN2rY5M6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 460A1606A333
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 21:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 460A1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=MN2rY5M6
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0426a65e0so1741475ad.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 13:27:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765257; cv=none;
        d=google.com; s=arc-20260327;
        b=NkWO7dtyGTggUrD3VKdZaluMsW64m/986cqG7O5Z3mLCeCGel+Xuo5Oe2U9M2UVDT8
         EoL4PNxbiipQmA7sSbkJRtErdUdqFu4SLzMSVCIvyXsyrbSu6dVJKVqNyFoD6kyUgunw
         pnPzwM+BMCmjZanr/4l1TvUEQhrS5+OMYZj2FLUL+J++6KDANr1E4fgZbhV7GEbE3Uuo
         bbIFJUEDy3ej+9pQLCXak0oDriSx6EowZvbrZn5KfH7NxzAEsxf+n4ZJBt8LvUJw6B26
         /cPuHyvBEg8YMp7snvl5kad4Ua9d3QRYkbh2dRC3tlhI+HS/lLKgO9uPwXFWns9U1kj4
         C56g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=E0aHxPBHXFINElM8ZM0uYq34egtkwWgibSFIjdkUapg=;
        fh=m9PmE8j+qzzftu2PQHJ0jb+gsNgnDx5XQUuf7zwkK5A=;
        b=WSSHYUdFLQ+PxjqOG7e8Dvs3FbckPpjizhbyzRAc+nJlbcCYspLZ58+TnMGILHYqBm
         s4tc27INSXuCFagsenAxLhMsXZ9bU23bCHfy0p+dUNyUbpyomJrhn7vNpljxqcG+nVhb
         2qo4xNFJD+Tbi+8j1YXA99a6TQDTu13dcskzmbKFSrLKB5IwfeKd4sOs7Br4oymptUCN
         MWDwovxxUH9dY4eGQ0erpGNh7aLteIpKlYFoUwf9sarWvXbJVi2421YPuZL4tdsFYPIN
         OHnoOX89mJ2PMHxJ3HCZS7HaSa11Sm393jA4IG3sv8QdmQcNt6XXp2vqxpLASJ+u9ljw
         GXNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796765257; x=1797370057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E0aHxPBHXFINElM8ZM0uYq34egtkwWgibSFIjdkUapg=;
        b=MN2rY5M623mwPqfm4jsfMjnZfC089gonUFCxgbmYEcxeoQnQJg6xEOnKKwdUhJkAFc
         R/KKCNnxdpi9EKKzzd5uJq2arBfcz/P0V9x3Nj43gZXlRCXONV+paULgG9pX1syLKFOY
         pr4QvHWDqrqxVWDaXKwIpmr57UMbSuK0IN5WXQKbifQD+zNampGbOiwr4Y0mY6qaQtDW
         gMN4ZB51tQlYX2x4MHsqrIkuqDOyDT+GBeaQ1z9YMgCuiZSsGTrff70evFniwoXg+bQ5
         55d3nEHTKEh0KkIOL0oIlTKbBHvv7TFzXaVtn+yuO+pdudIsJ2T9+vbXe1pPH8hkTRHI
         ITjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765257; x=1797370057;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E0aHxPBHXFINElM8ZM0uYq34egtkwWgibSFIjdkUapg=;
        b=egD90nFhjrckqMuXvnSVsif23yIZUJC0AhtFZGBZMM0NyqOdBhkEVScX5MBdlnyPMZ
         9uoHl8YwXhadgOdci3+4XKn5XWGv5D/nddMPCvn+u7L6M4kqrgEbCZBfHUbdz2oU1i8w
         JGP2nwLHNCF4ez8s1HVajU6b6PC1JmPx2JWC3mytPBk8PvOi9184nqMtOX7ozxSmCDT8
         8zEO1U85mLR0m3MJpYhewrcbWwo7pVoeYlGEz3GW7TSipimTGLZqmxmlXXszLwbw7SYv
         jaLlVzrpkDXQce53rvIlxvHoXckEqBTZNMZFUzVNytpy5ZroU3fXaNyNc7dnJPsUW9yE
         tFkg==
X-Gm-Message-State: AB4q+uF6eII6bTifsvnPcj/QJuwFfqTNRhVVXbATk115Da8X6PH2xYbT
	24uhINO3kGzRx1Sq4TTF8RX1tSsHOs1wIR1MNAcjVeW00TxewLVk9wRCAvgtje9j9K+1sMrlreB
	OnSC+nm+WlTXiHyVEGsYjjsZ0C/PWKIh1KBwgfz8S1D8YjZ2Sdc3nyA==
X-Gm-Gg: AZFdTZfI0hxqaI0itCX+vQu+RgOMMmT11AV9VAVOHUwhhAmCNslPHR+fX+r/pslFpxY
	9JzKibhKuCGvY08TDFr7n7O934P5eMEyYxz58B9bxuuStk9kKO/47/FkxWnESGHTJ9H9TZLvePw
	DmiILPxycfiuBQz9bCIXMxGuD9OiTwKMz536+2xo3bQx6MEe5dDw0Dh2S/rIv2ibSFu1F8au+8q
	uMqqB8yjOSF6WDxDpqdBaJW78ugFkAqqPc2kTElt9icX0JZBvo7+UXr4OpbIa4CzjOy0Q3K8IGT
	qivlV3hGGOsMWNi5scZhpAO+YI5dKk8rotLHieYYENaep+OAiJikgAQ0qqE9svAAJEi27yNg9VC
	h8zoKAoJFVbZw58KCnNqEolZJMYEaYML2EnHBQ1wNb3/gOtiOHVw/C7effuqFHIArCSJP
X-Received: by 2002:a17:902:da90:b0:2ef:fb5c:36d8 with SMTP id
 d9443c01a7336-2f42c5373b3mr5643315ad.29.1796765257618; Tue, 08 Dec 2026
 13:27:37 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127092325.3563681-1-xiaolinkui@126.com> <20261127092325.3563681-2-xiaolinkui@126.com>
In-Reply-To: <20261127092325.3563681-2-xiaolinkui@126.com>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 8 Dec 2026 16:27:23 -0500
X-Gm-Features: Aa3M54o2kGFoSh-YK7Px5ZgqaeEMJjqSrsxSP6bNjO44FBXA5y7ftxu5ZztCF78
Message-ID: <CAHC9VhQqFM0cu0hXbSaxXbn2LgWWefkc0m-1ymhmc-+=A2YvOQ@mail.gmail.com>
Subject: Re: [PATCH net] netlabel: fix duplicate IPv4 entries in the
 staticlist dump
To: Linkui Xiao <xiaolinkui@126.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, James Morris <jmorris@namei.org>, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Linkui Xiao <xiaolinkui@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 4:24=E2=80=AFAM Linkui Xiao <xiaolinkui@126.com> wr=
ote:
>
> From: Linkui Xiao <xiaolinkui@kylinos.cn>
>
> netlbl_unlabel_staticlist() keeps its dump progress in cb->args[]: the
> bucket, the offset of the interface in that bucket, and the IPv4 and IPv6
> offsets in that interface.  It clears iter_addr4 once the whole IPv4 list
> of an interface has been walked, so if the skb fills up while the IPv6
> list of the same interface is being dumped, cb->args[2] is saved as zero.
> The next round resumes on that interface and dumps its IPv4 entries a
> second time, which shows up as duplicated lines in "netlbl_unlabel -l".
>
> This needs an interface that carries both IPv4 and IPv6 static entries an=
d
> a configuration large enough for the dump to span more than one netlink
> message, but once it does the duplication is reproducible on every dump.
>
> Clear both address counters when an interface is started instead of when
> it is finished.  The skip counters still have to be cleared only after
> their own list has been walked in full, otherwise the offset saved for th=
e
> interface where the previous dump stopped would also be applied to the
> interfaces that follow it.
>
> netlbl_unlabel_staticlistdef() dumps a single interface and never resets
> these counters, so it is not affected.
>
> Fixes: 866358ec331f ("netlabel: fix our progress tracking in netlbl_unlab=
el_staticlist()")
> Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>
> ---
>  net/netlabel/netlabel_unlabeled.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)

This also looks good, thanks!

Acked-by: Paul Moore <paul@paul-moore.com>

--=20
paul-moore.com
