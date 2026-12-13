Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797130565;
	b=aCBOEfzSnznBY8qxMXqE1H7jmsidX7Asa6zHZMJCS6tXPzf/KZSZRXkLSAUrQm4wW7OO
	 N9JILhV10B/rMtoQoabXge2B2g53XPAENKWnb3i49Au25QIcGGx+UFBYZkGXJjP1S/kHJ
	 xwjulX7+VJJ8v7rHhdH+KVAuM6/Z7VuRtY79YwTXbTzU2Tidr9fMUvmm+2pcGdBqWutob
	 XWJufRswJrqGgFTi5W2rVKhLrGDKJyj1w13sgTlguir0wBQDv1XHCUNpRo3g1u3SE880b
	 q0F89MCHx+wrZz1US++T4zT3/MtUvVr6O9ZnBfuc+dLGzmytXNcXqspU8/qVCLTFrqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797130565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=gQPYB5sLZxUAprf19BCwxDd5KtGtgMCP7dLIY/h7Tbw=;
	b=5h/iZLpaHNio537ZguYzJv80r/g7OADYJDErtb1SG8iWSqZBUY6NB2Xw/f1N+3yrn0TY
	 EP7vGG+Ltv5GWIkigfWoDpmfFYsiB4rfCxi9xHjZN4mh5SJUZSiYM6jSfhCxbWgq4rf6Z
	 orgGLkfN77Me9yybSVbJi1m2gERyeIDNqFezQCfuO/lJosmJxAueUtmTNB2FO01//PY1Z
	 cdGXVoEkz9zfcvk2xQM62mHE2R7K6RNMr5jAIXdQ3F2pS5ULYHPv/De86NixU5olzpkmY
	 m7qvy3nUmkJ6b7JAt/9tRnBDGssw+bGa1O71yM/BxsEbnyGggylYvzgtt2qKLftdWMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UWFSgSOR;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8655F606A329
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 02:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8655F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UWFSgSOR
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55c5cbc838aso60562501cf.3
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 18:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797130564; x=1797735364; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gQPYB5sLZxUAprf19BCwxDd5KtGtgMCP7dLIY/h7Tbw=;
        b=UWFSgSOR/aWpKbsHZjFzjP2+gxzPn5d/K48CX5UOy0TQPUpSqfgFc3UTfsVgIQf+tK
         Is4hQWzShhtXVFCqbqChuBHAaI5wfTk0wFrFbpX/r7uNf7Lh6DfqKGD/G00YigMEuYHD
         58Qt6Od5BRZQSm5gRIrDoEQ02zgdMRfrhTxSPHCv80ZmaXLcnls+98sbg8jKD4Ef69b0
         +zJ6aDmXnfS+uAoaCMvsi6Jb2VhzIkWAmc2Jpv4Yo0WP1ialkeaTEhBvGH7mVhB71Mjz
         BcnLrYkNun2XdTp0aQ2qpTLSf4OCRQkKesiv/qMXztGNmJAQnASefWAAelv1Qsx6t6Q3
         UKYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797130564; x=1797735364;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gQPYB5sLZxUAprf19BCwxDd5KtGtgMCP7dLIY/h7Tbw=;
        b=F3lmnieWI2UtSEtdvwpMtnK16S98659u8yR4btH6VsVzBfkpMCCnPRxEZ7CPyBdurn
         aiBO2O4IV1s2T6cG2dQorWW3f3V3mDF7K5EzjdLY119EatBS1ox8Edn8UQ61A2usVVoO
         c5v0cGv+LQJ4sxCugQDY0FOsBcHa7aufeU7J9iViFj41zw5GkukqTnTQSatiCe74mIBu
         sUxvLOMJqSYAtDrXiD13F+PugWigxPxz2hWVq45TIF9nt+VgPGHEDE4YBWSmvmZAH2Bh
         JGDMa4tsCoJpefumnuK/kS5TlmhWeR/9IXki1+QJGsBHKNr11f6n4XQohTQV2QOxsPaj
         68xQ==
X-Forwarded-Encrypted: i=1; AL+hErHWt133aSqlFMtXsm36Kjiaf+ZCGcLvZuUjPvExnCx+4/tOUvi+p6sCuzEjFBZlOLLgHqw11JE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rvMsA0ewU7HEmQyisoZWuesDRXOxf/OWrc/4TSKaw0+07mdS4
	i+YacEnO9GhHLhkquaFtV7JVP6NJjfrVjf5t5QlHsi+WFE1qpRRBSfMRi92L95PjbFGDqv58efH
	nlWrWQkVWcg==
X-Received: from qtcpo4-n2.prod.google.com ([2002:a05:622a:e404:20b0:55d:bbbf:a2ac])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1791:b0:55b:afbf:aebb
 with SMTP id d75a77b69052e-55eab582f09mr50406221cf.24.1797130564242; Sat, 12
 Dec 2026 18:56:04 -0800 (PST)
Date: Sat, 12 Dec 2026 21:56:03 -0500
In-Reply-To: <20261204203630.237029-1-one-d-wide@protonmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204203630.237029-1-one-d-wide@protonmail.com>
Message-ID: <willemb.25e88107af267@google.com>
Subject: Re: [PATCH net] doc/neltink: rt-link: add RTEXT_FILTER_NAME_ONLY flag
From: Willem de Bruijn <willemb@google.com>
To: "Remy D. Farley" <one-d-wide@protonmail.com>, Donald Hunter <donald.hunter@gmail.com>, 
	Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org
Cc: "Remy D. Farley" <one-d-wide@protonmail.com>
Content-Type: text/plain; charset="utf-8"

Remy D. Farley wrote:
> Fixes: b588019e85f4 ("rtnetlink: add RTEXT_FILTER_NAME_ONLY support")
> Signed-off-by: Remy D. Farley <one-d-wide@protonmail.com>
> ---
>  Documentation/netlink/specs/rt-link.yaml | 1 +
>  1 file changed, 1 insertion(+)

Commit lacks a commit message body and subject has a typo.

Code change looks good, but please address those and resend, to net-next.
Add Cc:s as suggested by get_maintainer.pl

Two possible things to mention in the commit message are

- rt-link is a handwritten C family, not generated from YNL), so this YNL
  change only affects userspace YNL tooling.

- a one-sentence intro what RTEXT_FILTER_NAME_ONLY does

> diff --git a/Documentation/netlink/specs/rt-link.yaml b/Documentation/netlink/specs/rt-link.yaml
> index 81b58633911d..8ad3bd043f2d 100644
> --- a/Documentation/netlink/specs/rt-link.yaml
> +++ b/Documentation/netlink/specs/rt-link.yaml
> @@ -796,26 +796,27 @@ definitions:
>    -
>      name: rtext-filter
>      type: flags
>      enum-name:
>      entries:
>        - vf
>        - brvlan
>        - brvlan-compressed
>        - skip-stats
>        - mrp
>        - cfm-config
>        - cfm-status
>        - mst
> +      - name-only
>    -
>      name: netkit-policy
>      type: enum
>      enum-name:
>      entries:
>        -
>          name: forward
>          value: 0
>        -
>          name: blackhole
>          value: 2
>    -
>      name: netkit-mode
> -- 
> 2.56.1
> 
> 


