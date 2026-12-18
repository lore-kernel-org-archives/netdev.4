Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625158;
	b=4Pz/lZpGSiRxFKgFs2/D81CkKwli7cE4Bl9zC9gAEFjLUYW/OwDKyJFYkEl0QMLcXslS
	 xHUijHpn/BFWjlTUH+eoKQw/2CH58G69IC9BdhHCdRoHcunhvNiQRsZREirzfMCQeq7hZ
	 UaecVY4Vo4T/8KZMoeGgXdNGm0UbHND5bDyZuXSeWRWhMr8WoLg3rsHLblVyoLae4FmUe
	 B/b4VBose15G+oktG8BKdTK0+TWCSmJS7VKVH35HyRdqZ0md7+r2/nE3ld3L5cjhvcXu/
	 WiaAfxlQnb/wudPwGoaOKxj1K6bLNdZq49iSWgk2UZ8bzhDtWr7iQTLjpVmEyI3dXDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=TFWf9KAPw8OJBRED69pIYNAcozzCV4hRFjjIewFanwU=;
	b=5AQkKfM3L5UPh8VnOHUAIKKutjtXT4rSkcFrakBkugnmhYWGXuwsYN3qPMt9FwhoIZy3
	 unZWfcCqYzEM99yAKdiL8Epjjiob8dp0FNnbvfxys5JR8cX0+mzn0Huw2fsSuCipshaI7
	 unpZuzuzfndQaPqlzDcyZLQIS6ziNH6bsi8/5S1f72absO4A3Ptylc2XNcLdLbVKeRpPY
	 MerFYXBM3Qluu9tF73ebDp6eqNWk3iszcockxObmw7kXetGEnB++nTkYepzWbLfanpVeQ
	 8mSPZgbmb382fq0sH0oMO+ibM+lUsB1wpx5Nkqc4PnwQoTSxzZkUwWgMovekx9qYiqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmWzE8zE;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C97606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C97606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmWzE8zE
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so19413255e9.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:19:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625156; x=1798229956; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TFWf9KAPw8OJBRED69pIYNAcozzCV4hRFjjIewFanwU=;
        b=xmWzE8zERMgUkWhvNhEJmBHFQ1ZBuKrU5vtjMURjW/dQax4XZ/B1jGPlnpL/xXgJLC
         JdKBtAT1mOi7Fl2CXP+im15892qvv6b1LL+gozymLWzonBlNR9myiAVah73NiLf5gu2Y
         F8KZBd5uwA6pxJdvnoi2xzX2tY0KbMmdIarNdf6uDxfnH+QhpdS8mgi5I2ZV8+67n10Q
         MG7lghmEW6I277NeHqY+J9wYEh+F6mbmiljpATpf5Mg0WxAn9lVWts54NXcBaPMAI+LB
         FmLIr+fipXM7Inw0nBJBYeIDhwmky7pEazWQkFJQ+/EJNN/xinOwhzzR/k649k+iYl0C
         Acog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625156; x=1798229956;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFWf9KAPw8OJBRED69pIYNAcozzCV4hRFjjIewFanwU=;
        b=GlS+hrAxzWQP4Og/qr6lFEqfVxNIUlxOg79lxVemQ0grufsXQb53iUG8ocDbQbxEm1
         2tY5SqQjA/MsLaqUDVuUZKOCOJpS34Ff4tn1W68Cdhx3QJ1kc1FZwGMBky+onLpeCdzx
         vB0M8niO1rlfTP2OkwRMnNqpEQeA4UJQzn88u3dbv6KoITToBotxbWEjRqje8gAHoRnb
         sqN7d5Kj2mmO8VHhe55FeU4+IbnaU67qK7U0mmVDGQdSNDdeU/jj+jYF3ivayk9dGZpA
         4oJbATYN1naR7v8KfoiyOxoiTZHjEWVlSk20ID5sxDJ8PjR4GB259uQSQkqHOwRspWX8
         xPgg==
X-Gm-Message-State: AB4q+uFDNQCqD4C8sharntQy1wm6Qx2rHPw6UOya94AHuMXoYmVHIo/2
	wYTkZhVyZedUJWpJFx0MEapqK/9/S1evAniTGvL7hHpISMEfPo7hQ0lj
X-Gm-Gg: AZFdTZclou5tAUW0COoPW9N+EeH7DWTBEU8T+q+lnq35N87GY139uQUjqAzzCJQJcr/
	FMRPDRTVRyowHW0iLEVZyjK8NtmzPOpAzavUmCtYNO4Df2WqqaoLuOFc/YMF9oYY5LRP1ylRnNV
	5oF8ZfMfEH5fjchFeYp+g5cR2E2wy5kfywcF31BO777MsvhR8NZjgXIM3NTMfZzT9JJVzrrm/uz
	immcNhsOHWop4je3D/zfJdbgMvuxj2ieJy5NzP2WGyu5fhxZNXwuS5Uq3fss1zqb8Z6mkOm9JU7
	qYF61jH1clCiFEEbmA0aKkOOoW37l+OajTrnDjPTA9cGpL/bSug+D+d2trLjBFbpkX9/xbvCX5T
	DXk0l2lYyrVLOYuFce63Usm79Aj7GC4qy2v9SMuR1Pf3H6YKMyqYGxzEXQhQCzSVLdEMOkt/++e
	ej8hpx8HkABxB300ripMH63ZOyk+CBc69leIJrMpEkhlei6ZBGJgbLBlxSwDdI+cwjsvetqNTzh
	DZsVooGQ/Os1FtB49aiyP5fYNoWn7kPuUF/8MwMyvLHFPBFkC/n5LZUQc9u/Mjw+s9q7iEYSvcA
	IBVQSXfNpKIjwAM/ndG2JVl8F4NErMDRKc8zn0A4kKL66Ag8AN76/Pnc0GUMyI8LFA/fYU5tHYc
	CE23IlwuG6MfDT3sg
X-Received: by 2002:a05:600c:4689:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bd9e0aeddemr119600745e9.11.1797625155740;
        Fri, 18 Dec 2026 12:19:15 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebb679bb54sm15391044f8f.49.2026.12.18.12.19.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:19:14 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: kees@kernel.org
Cc: netdev@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	linux-hardening@vger.kernel.org
Subject: Re: [RFC net-next 0/3] net: Typed access to linear skb data
Date: Fri, 18 Dec 2026 20:18:41 +0000
Message-ID: <20261218201841.1956792-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <1797527797.ba561d51f620b906@kernel.org>
References: <20261217171114.1457818-1-christian.sagstetter@gmail.com> <1797527797.ba561d51f620b906@kernel.org>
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

> Some 20 of them also pull the header, so could you add a typed
> skb_pull_data() as well? Bluetooth would be a good first user of that.

Thanks, Kees. I added skb_pull_linear_obj() in v2 and used it for the
ACL, SCO and ISO receive headers in net/bluetooth/hci_core.c.

The existing skb_pull_data() takes a byte count and checks skb->len.
Since the pointer it returns only covers linear data, v2 checks
skb_headlen() there before advancing the pointer. The typed wrapper
then only needs to supply sizeof(*hdr) and the return type.

Sashiko also pointed out that skb_peek_data() didn't make the linear
restriction obvious [1]. I renamed it to skb_peek_linear_obj() and
documented when to use skb_header_pointer() or pskb_may_pull() for
headers that can span fragments.

[1] https://sashiko.dev/#/patchset/20261217171114.1457818-1-christian.sagstetter%40gmail.com

OpenAI Codex drafted the changes, tests and this reply.
