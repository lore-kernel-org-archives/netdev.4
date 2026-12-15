Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341396;
	b=DbOlvdqLv4+3QbaPM3rIU1m1XW9LkQq4fQ0L4lwH/zHiDJnPXlN3kI+jKcYpBZeQzjKo
	 RSBn/99uNC5JomHljGufaPxNnEAFM/bGpUfPYBx9mDYoK5CJaNobmuE2Ey+kjJQdSYX2F
	 Dk/koG6T4mdlcTvi/XPXd3JyTP+KvpAVV+YyVC/32VcEMmsA4N5SL1EM+CrjzjqCNUBo8
	 m5yBEfqTsP+g2nhuqNDKl4QZ4Tk1unnmGo2WLXIto0cwwgUJW7Hjgt/zWC8qgcs8FS+Fz
	 xnPj/6vsQ1vA2Uc/FCHMumLVJwO1t1WXMmqPTXyW+EE4sVxVIbfCqgDRqt1SNqMer3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JB2+DaMEimoNa8ldg+xO5VGYl3Vb3O3HqQ+pvaBpyP8=;
	b=lC24IyIrXuCAzjzzMkof+4DephmwYOtOfseduXb7nqKaYI1ECTIjEEa585ob1B1xmCIP
	 ItPLxoGL07iYP2fGoDMQQ99MPX4zLrZmXimwNC07nbIqF5KVr9HbfOyvGdyfCPc25W2pN
	 PJglL/hl4vHVas4rEsFX1khSkk8BPDSwRC9kmxcj2S2Ubkt2HhuBUcu/1aL8diFfYzfht
	 5F/ayXhpEBbkZP+Nq2DKmvx0BOA52fKwFLQtSjpjnegwDl6aSkN2tU//VhkbO6xzU1qJP
	 mX7CkwY1Qkhys37eeIIy2GLA3UEF5qQDTB1I6pDtSb+kHFKXCXBf2E36yxHM+AEaFtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cNWelXXt;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15640606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 13:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15640606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cNWelXXt
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so315692a91.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 05:29:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797341395; x=1797946195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JB2+DaMEimoNa8ldg+xO5VGYl3Vb3O3HqQ+pvaBpyP8=;
        b=cNWelXXthtq8NQD3Id3FJMke/i1LICLgOAKBaHnKkE9VzxU5bYhhQYF9ZptbUQXesR
         qrbtzODHpH31cdFhpGTeqnXn2B1qydIuf3dUjAG2ooyfoHgGs2HPbt8G/2QTjt8FIiK2
         1yMK7CCsjjxm3Y3uUr7rY8H7Jaojc9DtXur3kE7PHPZbIyM17Uc8uzIQF7+Oe/Qjsbl6
         FEc2IJu8ZiOlSGZqE4GtTZnpD/Tny/4oK3E0Sh6jdFmx8O08HCRy9eUnUG0cwoMNdlfC
         093p3trH7864S5PbRuXUvs9MMIcUElf3r0NUEXaw9+wSXm9FuHbd+9Pe1HeTdGLQUW57
         yPBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341395; x=1797946195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JB2+DaMEimoNa8ldg+xO5VGYl3Vb3O3HqQ+pvaBpyP8=;
        b=BiGjPUcjIUkrChdkT9fH4J5z4Gf2F/GzsMVkob2eLTZJn/C/87xugtFtmzwq8bWBf3
         AM3psouc/H6R04fLPMAWs6qfEx79I9h8RooSZtU0ldNbzJhiGFw9lOghHjxsQM/mi5/R
         +71vH7/gWZ2EURAXKy7vw5AT6W6Wf9g7O8ONSgQ11hDuyB3bhQJnaUKbm3oBRiXW2l5S
         YUhBWZAS6c1qJyIGm/LFKa80gIscYeq5D0dovC38nKWYsLMiWD+zhwrOKOQYs53t68VN
         ptfNIgehYvtW7e5N5P12qAfrdV02AAcgUtnIcgd2m09rL5CAhBX5Q0AVVp6NTVcT7ZhA
         EMHQ==
X-Gm-Message-State: AB4q+uEP9x54KzS2t+wVRkHmGNJCRJKQwxvyDelEHpuTUGhcWLRac5u9
	3wJCOXqSwy7+b5PP8ET7F62pLOaXOpDoMMwzQf2I5wvSLNNbpM6boaaGQgc6
X-Gm-Gg: AZFdTZdsUm+A2fQfZEOBeHXpd9qzHDuUWppWISQTE3fVZOtKCFptpfr03+tRwoMKKCm
	4L5l+/8GE9m46DsIkK5tWJAsUQEL9M8Owji0H3/2z/hTiVU8UliD3cynDlTolvZJrHE51ka+P1x
	3gRPmXEDyrFqe2AbWYyr9KBrsXxzUgNfwuvjeq2kcPNYrildWO9zI2ivSJpxxDXjzs9GJUGFbmc
	qPHlOZXDR4OYkghdfVnTnGvGqL89TKdRRgZS7Cmy63lgjRBbJrlsuhdEBe3sQsjFVWTGdt7O4Yv
	AEuRiKYNglGEuT58KXZs8B8rSar5B48erf9YHU6Dy6dB+PTV5mm/Emlj+iCzlrRL+Zfx2IjqqKa
	j6SCh8DqZxy+saWSyL+dasyarz3d4eOiY8nUx3We9kEpI1qLZmUKxLsqFuF+1WIc7pNKvppog5A
	Q+/j6snvjoVTPjFByvitUjnePKKGA6eDS5efKzL9/dmnbJbq4buyHOcNncqZboRY487jXi8xBsZ
	raBd4NZkdjxGgOEFL9q0F3g1eYbFuyKdtJB0PhKHozxy1dKTmrcqiWVtnCvS/guLdIzfjz/QY5c
	TakCRfBALK+rhfXB8R7WTeYzLUzvxeKBpheu7VUprpClF6nERZunmdhgLGkSnYprKVqkfUikcPE
	YCRZPAYE1A9g7
X-Received: by 2002:a17:90a:1542:b0:3b4:fcba:8c53 with SMTP id 98e67ed59e1d1-3b8e9fd89c6mr6917057a91.21.1797341395086;
        Tue, 15 Dec 2026 05:29:55 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm2191418b3a.39.2026.12.15.05.29.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:29:54 -0800 (PST)
From: "Jonghyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	davem@davemloft.net,
	dsahern@kernel.org,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Subject: Re: [PATCH net] udp: clear stale IP options in __udp4_lib_err_encap()
Date: Tue, 15 Dec 2026 22:29:50 +0900
Message-ID: <20261215132950.950740-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179733856535.3136.8045044796518801360@kernel.org>
References: <20261211115456.3306831-1-malhyuk97@gmail.com> <179733856535.3136.8045044796518801360@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>

Both are right, thanks.

[Medium] No handler reached from gue_err() depends on the moved network
header. gue_err() works off the transport header and does not read
ip_hdr(), and the err_handlers it dispatches to are the same ones
icmp_socket_deliver() calls with ip_hdr() on the received ICMP packet.
The only callers that need it on the quoted packet are the
encap_err_lookup() callbacks (geneve_udp_encap_err_lookup() reads
ip_hdr()->daddr; vxlan_err_lookup() only uses the transport header), and
those run before the no_sk dispatch. So v2 does what you suggest:
restore the network header before __udp4_lib_err_encap_no_sk() and drop
the option save/clear/restore. With ip_hdr() and IPCB(skb)->opt both
back on the ICMP packet the option offsets match the header again, and
both IP_RETOPTS and IP_RECVOPTS read the ICMP packet's own options
instead of the quoted one.

[Low] Correct on both counts. v2 spells the chain out as
gue_err() -> icmp_err() -> ping_err() -> ip_icmp_error() and notes the
IP_RECVOPTS consumer next to IP_RETOPTS.

v2 to follow.

pw-bot: cr
