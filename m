Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796045609;
	b=l/mV3BkQeNdWQd2rqeZGUJIP8mq0gtpWFntOet55sA5uvw9XQKXVaIJSGcUHacC6xTV/
	 dnR/2rnLlwk//7doUdUevhit3lun8pd8KdZ1G+hzVq4NHj3DPmtRnb4XamkTLAc6RSKAp
	 uuIvzQyJKpWmIqIAPRFuYGHxBwEHOATWtCOjdPwbbNpjohWTCEmomW32vXUmpTPr9RrfE
	 ZoyrVFYpK/f1ZV/KYiJjFvZiIlfqZf1nApwRNe6adGz8cH2JvDVzTJCc2SoHpkqaiqom+
	 lCH438z5yfBoAJFRRoa+abuE9MkGohCj6P90TKdhzcjNtZG67kcq9+2m+EPPiP2EIoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CBQDuzfrWXPZrdL1wcel2KmCxJRh9OOViil+D1albTI=;
	b=UimTtuohlYje3VRNvKMY7eICqm4E8hwmTJUFzMx+xHhf4AR8LcgFN+OMVHwDRHatK6Uc
	 4yE3/0L5Lp68gdWHjCZUJ3UmMHnQhWsSKYvQjDtKEhXqVhgIykrprRgy8LlCHHUhawmBV
	 LRmxQP+o365Yb5UiCicdYegAqw+gdgme8gKF55WuJLVsWyvS83gf73Qh2o9FFfWzCShvJ
	 sMVojut+CXraaQsIGavF/vws96Ao89P8cBB+rrLDgpOUVLBIx+8IE8Upy33fUuBgukAq0
	 f2Lo1UM67e67n8bRgqKwVBkn/7ThPqebqq99SnW2chOHVGVKpV+BSQh9XKzr1Rhl1qA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=fcD8I6CM;
	arc=fail smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89356606A329
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 13:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89356606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=fcD8I6CM
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c51a14bd405so693010166b.2
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 05:33:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796045608; cv=none;
        d=google.com; s=arc-20260327;
        b=cxicCIg9dTXEMenA24P38CQeQNXu/WoUGE+jm5b74wAHom2rSG7SGrQ1b0UCusdoyB
         6RzQP21k4LlwjyYV7GgUViqs2NPTACCh4ds/AYJEryDOLliQiT1Csce8hJb1H62MdqqZ
         8SFJIXBN4nqiczNzx3L6oEIm8UtrnYNTNWpojH9iHTUub4iUL7Ni1nHsjJCKBkiIOsa9
         Fpv/85ZK9D/DvLTnRXNdDB7ZccDJZmYNrkejsu/RLJ/lVxMbPe5OvwFPZJ/GE/yZQxgP
         y3C0iZW5v9VMo7oclXKXCk0MTkLWdbWdBb6jC0uxV/hr7Bw1ibXROXKPbW4/Sp98Dwcd
         6VQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CBQDuzfrWXPZrdL1wcel2KmCxJRh9OOViil+D1albTI=;
        fh=RfBUIt56Pbd6CJQSbsbqOm+dQGeDgJeZ0AoIWQsTEpQ=;
        b=e4uB4eALYFF3YjeAJ9LG4xI5JbnsFUL6SPmuqba/AYH0c8oUy6+PGC65ir8l6+uSll
         Tk9p0B74iMl399mZAZaf/dPLi/SGEKbZ1hgVKTMSOA7ltuwb79h3LKNolWImvYxXQ4V+
         Um8hTc7Ds+LhytUrSugy1NQd6oXBfgvUMMI8gRARaiuamZ779bWgQT+a/be2+KpLF2eu
         qQBJcfh/pjNd6UDf3vtbWCHkgGKHCMaZvnseQz8BueamQpwyrSchHfJkp8zFG3WLtxpi
         rCKlTiiEVnoo5bohqGe7aj5Vu+ch7x1gTw68LCXuRkjWQNSw3Jloqj++DNa1Bbx5aTb2
         YgXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796045608; x=1796650408; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CBQDuzfrWXPZrdL1wcel2KmCxJRh9OOViil+D1albTI=;
        b=fcD8I6CMKzUy7ACcYITKxhthkBFfv5KDrbaeqY6dBSZeHRdYNi0PW/hovDmlDM11rV
         jnznU/1bFbBOkQ9x5zI79CJpdCj+4T3A03oP/XXyKRSu/QFmdeqAgWy/96xrYAuhrke1
         CvgWLj6uilePARbNZ1RA6U9gW2I4zPi1xhBbfcQmS3x/Jq0bFvXEO1u3Qzw2F6gVyBfY
         OMUPsYnagkpCwvYIwtzSvMoBYOAqKbvYF8skhQ1gJstcOGE5DvhA27/j4vKj2Lj3suv2
         ve56WmrlP/6kU33Ow2aWBFgVxTTVZIAPdvGN7AN0b1rZVc8E0MVuRF8SHoaqAx25Hhgt
         YEuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045608; x=1796650408;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CBQDuzfrWXPZrdL1wcel2KmCxJRh9OOViil+D1albTI=;
        b=LZQvqpaYfl3M8YCw2gzdx/o04ELWfJI3p4ROGRaZVa02WKp1XA+I2N4M7+PBr36J5O
         G4beovljnRe2r38rAKWz1+Blm/+rsDVpu7Trq5gWumuuJiXP9h5JyiXa/ATSM1295KYC
         J7/NsNtobVv9yxLQRpCn/0r+yX4FkSgkTuA5uMcF4vYIFQTmfeE0noZgsT2ti6AFBTB1
         og+qJbdFW5r/SkX3T+GRArOs8Z+UWz4DAzEAfCZwXV83zgiS6UlKLJLTwLe696ArVDiQ
         c9qL+HFZ4nij7W2IHQ1wVR+3TD9LPTEiXu9bH3NdyKYPYjIlMf97Zj3dWjl3qPrePOu5
         0EBw==
X-Forwarded-Encrypted: i=1; AL+hErHDDUGzrLgrGkPHcUSsI/nR5OeAwxKZRhhDc6DpTqBH79FU9lw5NfM5eW8IKMO0Lz8T8nmPeCs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MXz2SyRhKUvB/EpwgxMbpef+xS2QpeWsgDTgZNRHUMeKgAGQh
	Nd+ny9hVKRCeQHyGEsbT5pVCMews9RGQbcBA4u97t5InYMlzNNn98Aj4ftxqHzoPZSaDci3Mv1h
	ZnDalFMVaN/8aDO7XJWogC/xfz1anKJGuK0/wA59v5g==
X-Gm-Gg: AZFdTZegD223HXEzE5AMF2LSpWjtPUStbd8do9pkzjEzSXHfo3V1h1MrtzfOjR/Svef
	gOvnftR4ek1ESBJmF5gKCI824JCH9S2tilw6LdQ5TP5AWeNmQZ+UvMB+7nDvqxWPKwzDoGgMM3y
	XNrLmWQHLIA+LB1vtY2gkApnRqFYAH5kA2ZYMFO1/2apu52WbWOEnQv87zEyLW4J7Bvf7roe6TO
	4+gYe1P+Da1U9N2EO+WqXrvL1UtCfxOq2W4byyyD07nsUnkVRlkfwKlyy1VUo6bA1Q6rYQZjtdl
	q0GZ/g+Xjo5vaDFp0xhBcQst6+ZdcJhL/dJyTqUkwF2bCgM4lmO59S+C4YRGO1ZET++QxE64RtM
	aCHCyLuxpBgCm/mo0oVOB/auVKCO7r47adZhgyXl8
X-Received: by 2002:a17:907:d01:b0:c51:8f06:99c0 with SMTP id
 a640c23a62f3a-c518f06aa3dmr1652696266b.25.1796045607827; Mon, 30 Nov 2026
 05:33:27 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127142550.66326-1-rmustafin@cloudlinux.com> <179587778754.3135.634434342885030903@kernel.org>
In-Reply-To: <179587778754.3135.634434342885030903@kernel.org>
From: Rustam Mustafin <rmustafin@cloudlinux.com>
Date: Mon, 30 Nov 2026 20:33:18 +0700
X-Gm-Features: Aa3M54rlFEIjMRRyTihH3aojSExmxFfChG0_R0uIqWVbhsDFw2OFKs5KOAGCOVo
Message-ID: <CAG6=z5vmGYE3qziF+0o5KVJESDZsqzSrGpiTyfuLNDsfMghx4w@mail.gmail.com>
Subject: Re: [PATCH ipsec] xfrm: iptfs: report the too big error to the
 frame's own socket
To: netdev-bot+sashiko@kernel.org
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, chopps@labn.net, netdev@vger.kernel.org, 
	ipsec@lists.linux.dev, linux-kernel@vger.kernel.org, sashiko-bot@kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Nov 28, 2026 at 9:56 PM <netdev-bot+sashiko@kernel.org> wrote:
> > @@ -1832,7 +1832,7 @@ static int iptfs_is_too_big(struct sock *sk, struct sk_buff *skb, u32 pmtu)
> > -     if (sk)
> > +     if (skb_to_full_sk(skb))
> >               xfrm_local_error(skb, pmtu);
>
> This fixes the IP-TFS caller. Is the same NULL dereference still
> reachable through __xfrm6_output() when the SA is a plain IPv6
> tunnel-mode ESP SA rather than IP-TFS?

[ ... ]

> Since this is tagged for stable, could __xfrm6_output() also check
> skb_to_full_sk(skb)?

__xfrm6_output() is fixed by the earlier patch, which this one follows
up:
https://lore.kernel.org/all/20261123104236.4179425-1-rmustafin@cloudlinux.com/

> > -             if (xtfs->cfg.dont_frag && iptfs_is_too_big(sk, skb, pmtu)) {
> > +             if (xtfs->cfg.dont_frag && iptfs_is_too_big(skb, pmtu)) {
>
> This isn't a bug introduced by this patch, but can this deadlock on
> x->lock?

It is pre-existing and this patch does not change the locking. Whether
it can really deadlock needs a separate look.

Br,
Rustam
