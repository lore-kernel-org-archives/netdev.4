Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865518;
	b=yGAnDnR6Xr234nissnwiqftNaT3TLtoyoFbK5oliLdQptNLADvJC9LWm8qfUorne8eiL
	 +/WJ+ct3jXtxVqybe6r1UlTa88mTeyYLuYe0i/LI6VxNWlc2TwIANDrSiNEeu/cosrV/I
	 C26M5eTxYui4tqrwo7DSmEC9/fwWNcWhIzdauRs71PH3auWmvFkYgbaPfixmrIIMqqjpm
	 lH3BPwtabpjghuTuaYPj5bOF1c5mDkB/efCc/WDO3IRTEoqYrwIn41G3QfLM51Eb0ZZBi
	 PZH4m+DjR+gHHi7zBML9Vc3D2RadUhsBu1czpxvodt3Fguz+wFLOX3Qd7v8akylrOyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=Y0o67soV6T78xzqBqUMrfA1lGYn0hriz6v/pAYjdBic=;
	b=AovOfhrnwjqYk8kA79UnAxGn2k9KKWhUcHeSuKAcjEdCbJh5gJJFzbnUVEGrWPIMNot1
	 STGfF3wNbIrz+9qc7i88EpRfUa6Atag+iLvpvtQ9ndRHKT9ahMXfc5QD0zlyfAGKB8Eor
	 LGbi2YQ06dEtnkCB1+axQOHMcQiCNQqWrwDltGq5g4QE5AVnLKulBuqx/tU/whb3+G7pT
	 bPRnUm81nUpf/X++wA8XcgJlkNSbqfjV87dGWDebnDpIkgIptV5WZeERV/ZlcZ858Wm1H
	 hsUpkfq0jV+Ini8Ed+RLs9+yF4dVEYAtqT04s184/4IslHFalLHUWM4atYGyJUqQJtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJ1aOVHA;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F87F606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 15:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F87F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJ1aOVHA
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-560479d5bbfso46183571cf.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 07:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865516; x=1798470316; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:subject:cc:to:from
         :message-id:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0o67soV6T78xzqBqUMrfA1lGYn0hriz6v/pAYjdBic=;
        b=NJ1aOVHAbxUcIIHNbger57PALhiGYRCgxY9Xh8nRf8yYI2geIi9IPJ5tgugmA2tvw+
         HmPqx1prpRlfFlWKJ1dWKgYAGk/SDoQkx31YjDl7FwTjCh7TYCVM/dxL7k2Ufy/D/SbQ
         38OsZyD0GM2gfkSzrYJaMZNhaBGqIPMO+BIHMFPElORpWLS58zF4lSx5Ip0eibZ66Dpd
         wD1GFnBnn1nUFGbsremmbRqfiIWdy+l1oc0cB/7cGc1orgn5uJVYWeso/WKuxB6YcDvf
         TWKjrULSNjLk0d+IUiY4iF8PapN2uxM3LF+gfsbzkI5VXyZtknBn6kmjT9rwRZjhXoSV
         kA+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865516; x=1798470316;
        h=content-type:mime-version:references:in-reply-to:subject:cc:to:from
         :message-id:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0o67soV6T78xzqBqUMrfA1lGYn0hriz6v/pAYjdBic=;
        b=ndmoeoBXBo6dGYEn0esApb97Ue+pzb8PUguB73AKbcyNg1XF5Nolw2WIEQcXHBHOkA
         9YbrGbC+5lZQSg03S2v8nfuKo07Qys2u8M4t9zQx52Sf+1/ssIW/BjiNpVtzoWQAdsvg
         BHemf5vdJaMwcoCIB2PtFeJ159rU6IxhZr7nqYYAa0wYY3HfM8lhkHLil0V4tQPwcP1i
         2iu0a2OYTi99MNNKSRV7i19sV5KlB74g6YwqvmiNQzGmUZGS1RtFQkIC7S9h2twHRrPY
         rC5xNi1Q/1+EodreOmcoPAluQfPrHG2L7w2ofOXrouHmS+MxEueqYuLg2pzGYKooxcec
         4mnQ==
X-Forwarded-Encrypted: i=1; AL+hErE3mmYysrjVHTefgya02crx9ETOoAgErv0Z4Z2UTySAg9l/zKbGn/5PldnKrX/eb9JXt6rBiAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYw3o0HA197J+zKJRwe71JTsDGJq8XAim9dY+2tA0bLpBhTtEc
	TY8Da0rvaqxd6j+wAsQHsWZbSgK+S9pWrHTsrQsCG1UD+3LrkL4oGQRQGCHMw6Ag
X-Gm-Gg: AZFdTZcgFRjRIr/9eukdhikSlJhXqeELOdNcZHTfMklPrhS55prB+HESdz69gpY40JX
	4kuy9DQ20coq0RjNWVsvXaX1mRzCn0ebaGr1SLO/lexPUNd4cZCX+7Ix9QI8lrBvZXkR6nL7hbb
	18SU45mJ5cQg3iYuKi+L6cFccSYvTCv4/1Kk7pBtfCUNoDri7QtstWwy2vf+cDQ6P5tA2rQYx5g
	34s50jC6DNDKKvP1Vg2RrlfyUvqbj5tWvU1N6rjrW4r+2hvMN17WBzTvP/ZENCP7rSSrObeGh/F
	UAx4OqJUo/lnRpzu9fFO5zgONnYzyojfpiZBvpclStRTBqit/qDTHve/xMFAlhTYe5JDgMwy+Az
	IOJIRCNu8ykgqjlnDcHGNhRAGG7GPrzPm8zpvM70m8a+6e+/ftaQ0psujYF6905VdzV4+563beg
	6AatZrpLK8PZUzWhzHfi+tIvYbPZAqZnpA84ZvYtiCzEDHxUfAlHqZpKxEyskVyu0Ni4Xs8tM2T
	AKXUAmOXgGdRYcMlSwcfNpllPFQPN8JfybMVkRIdXuz0geU3fatZ65J7jAN65lH37hdKJ/UNCRz
	3Z4XeBax6rsNRmeni2E6dMi7nXcKu6qJIv/8qcdzITPdfSy0cQyKIPU9FkRrCS9Wk0Nx8yYV5p0
	kI0cwETBVlv/fHcWmOv9dBOtq9+MOfwmY218DiYkFSbZbeQ/K
X-Received: by 2002:a05:622a:1ba8:b0:560:260d:cb5 with SMTP id d75a77b69052e-5606a666dd0mr126609691cf.34.1797865516411;
        Mon, 21 Dec 2026 07:05:16 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a42bb6csm65565741cf.0.2026.12.21.07.05.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:05:16 -0800 (PST)
Date: Mon, 21 Dec 2026 18:05:14 +0300
Message-ID: <5173984eb6d95b571a96a1e8391e3087.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>
Cc: Matt Johnston <matt@codeconstruct.com.au>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: mctp: unshare shared skbs in packet type handler
In-Reply-To: <de767689f9a343aab9af1ed7ca3313507c88b679.camel@codeconstruct.com.au>
References: <20261218194159.45-1-ndokutovich@gmail.com> <de767689f9a343aab9af1ed7ca3313507c88b679.camel@codeconstruct.com.au>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hi Jeremy,

Thanks for looking at this.

On 21 Dec 2026, Jeremy Kerr wrote:
> Thanks for checking out this path. Is is worth deferring the (potential)
> clone until we have performed the header validity checks? The complexity
> there is that we may need to defer the reset_*_header() calls, which
> gets consumed by mctp_hdr().

I looked at deferring the clone, but I think keeping skb_share_check() at
the top of mctp_pkttype_receive() is the simpler option here.

The current header checks cannot run on the shared skb before the clone:

- pskb_may_pull() on a nonlinear header calls __pskb_pull_tail(), which
  mutates the skb's linear data and frags and calls pskb_expand_head()
  when the skb is cloned or lacks tailroom for the pull.
  pskb_expand_head() refuses a shared skb (-EINVAL and
  DEBUG_NET_WARN_ON_ONCE() under CONFIG_DEBUG_NET), so pulling the header
  before skb_share_check() can drop a valid frame, and the non-expanding
  path still mutates the shared skb.

- skb_reset_transport_header() / skb_reset_network_header() mutate the
  header offsets in the skb itself; at that point the skb is still shared
  because the receive core holds another reference while it walks the
  remaining packet type handlers.  mctp_hdr() reads skb_network_header().

Deferring the clone would let us call skb_header_pointer() on the shared
skb (it copies into the caller's buffer if the header is not linear), check
that it returned a header, validate the version and addresses from it, and
only then call skb_share_check(), pskb_may_pull() and
reset_*_header()/mctp_hdr() on the private skb.  That duplicates the header
handling for little gain: when the skb is shared because of another handler
(for example an AF_PACKET socket), any frame that passes those checks still
needs its own skb before cb setup, header pull or queueing, so only frames
we would drop anyway would avoid the skb_clone(GFP_ATOMIC).  We could also
move the check after the !mdev early exit independently of header
validation.

With the check at the top, the TUN + AF_PACKET (ETH_P_MCTP) + AF_MCTP
reproducer runs clean: AF_MCTP receives the message, AF_PACKET receives
the full 7-byte MCTP frame, and the run completes without an Oops.

I'd prefer to keep the patch as is, but can rework it with
skb_header_pointer() if you'd rather have the clone deferred.

Thanks,
Nikolai
