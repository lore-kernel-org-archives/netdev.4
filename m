Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464416;
	b=GRnFKWhWuNrnGlrRRZiYnDNLAfmcT4goaPak9TmLty5LE7zcnLTYFsD0l8Kc5L1O3T0y
	 0RA3S2OuO306pWYuvDRLPL3NVcA/JGMfSbXcPXaxBCWkKA52YYRLZWzIm22HHg3dYVTp3
	 81/EeV8ekgLi51bGGX5ZRKeXeVVYclIWIXhicx/aTx5qkhBxJTe8jz+Gh4IoyllZHTxzE
	 bCNhcfoth63GetdaCQ+3jwFVQ2HssH68kEDepE3vRgrZABJ0+Jpid9CU3yTCRQIqSBrDX
	 YPVrVGEZEO1wL3hMwElPaJOeQxP+tJGhWUsFmwXAnMLkYqbPcAT8SYAIQehrmlSrhkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EFLM9zbnbTdDYrByx4/2pu8uRMjVy1LD1VM9G2agE3I=;
	b=lP5h07YXe05zFY9l4QwqRH8SsSr8665UgvWlEth8MkokCdeMEuYEZoze1FlBgATty+QI
	 YjYV22V+MV9XZd2wq6pOL2iBmMdNvfo3S69vr9hb7qDZ9EdFy1tNCHMTxDxlZjj8mFM+M
	 Q95ZBUaB44ZDeSaYrF1bB2MUBR4rrzM0lB/u2cStmiyUox7q4+1h51Iu8xCzwFLbMSyOP
	 hjEi3k81Sag7VeReGY+aO0LWkvE8Py1E7oIMNwuBsTold06mur+cpW/B0J/y8PiTPvXb1
	 829XPFk1CtYWZ0O2OmVwA+n2jA3laglqPeYVDSHjqOJm7GXTV6fpb61KnXfgRdALXXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=erO7+zXQ;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BCD4606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 23:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BCD4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=erO7+zXQ
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so154229a12.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797464414; x=1798069214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EFLM9zbnbTdDYrByx4/2pu8uRMjVy1LD1VM9G2agE3I=;
        b=erO7+zXQrwAk+5B5jV5CLVrUA1RfGW1X98zqcU2Ssv6+5L9m/30xh2wcMjxeYtWcjW
         NJ7/sGba1XRwSiylqwuM408SoH9jTVC0jT05zF9Na+ByfM5wg0AHktSHrnJAfefl0MFH
         U1xbqlY9bQty4Q6wqQ3G3A+rXsbBJPUQMwoPpBT8+bQDnUcSIbe4Tr3k31SzgeNU93n8
         +dvr+G6lIHXkkDDgLbrrLdfQeGjLPQprYTLqhJSG1QvSUyIHjEpGuH3G2h22bekjg6qj
         cmXJRzz57WcienM6Dd5tmdymASjWHRR7PsG+e5H8N65hPhieJ77lQDxhbO+XfZdT7Vid
         u7Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464414; x=1798069214;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EFLM9zbnbTdDYrByx4/2pu8uRMjVy1LD1VM9G2agE3I=;
        b=cdBQN2yoYmSAMfy016GmwS3eyM6cWHfwI7YpQBuackYAlC8v1PULvQqjsAcSvj4PrX
         ZGDAG0b3wUvWObMiV1z2n8oBJya4TMlKxGRj3tIwK2YsBoEyZJ0KY0/yJKwKN8lnLKI2
         RAT8OErt5CGw5ej3uwohTHackvzVau3skvgM4vGPz9N8m8SR7TBP/Ro2xzHB1Wl4Uc9f
         IxcyZmy5/Xe2MGVMlIjnWklKzJhVM18Fw0TkhBrxKzCSrzOjkkzt17eroBu8Mv80Uvst
         m8ZjcK/tR8xgAMURclMFEB/MEIOvy8WbqsMrBud+aocyv5Ov+Nr8+8ztmQY4dPr+SFo6
         TEKw==
X-Gm-Message-State: AB4q+uEm0vxzoxPquA5ocyEPVd1T32CTXI9ip/0kmrZ+12bv80YhtmAO
	3w8eLgUq31H92kT2PeTHcNqVYToes1tYi3W64Q0GIGiHBjgrB4pg7xjcF1RwHapvvb9loPlwoo3
	jBPOF41o=
X-Gm-Gg: AZFdTZeuEep+OCW4/u55WSzKxIYYun3eQQ/wGB4UXRo5PJ7T4OMiZ44Y7KV4EYotu5C
	0K8iX6CLpmZ92g3neX6gUzLrVPvbkLnP/ZcWrw/+sCrTKIBkVXosjn3sxU9ycRMbbgmUdXVypo9
	tFVakaj4+jcJ9OBmMkTUufV3n/xTZBvomLL6LejEZNsKaPan+ef9Xl8NQVOOifkcANT2bF8MO+K
	4xv22ekM073ANuXlfgqFW6Ljq9qUHTqPoJrHggZELIjVn40BgL70IGFjbOJS1sH66kZrM5C1oyX
	VjH5Rq0xvgt7L1ZKmJ1f8/L+3kfYrDqyDVu0hrb3LdxIs1+Hxh5gHwJ/QRVqkbctqmJdFCmcCLq
	b/X6nvST9wOnO2GPs+EQoP/ZhdBYCXuYc71n8clPZaR9G0dcrmtn118dg9NW8euWb5Lxm5elmm2
	QG6y1JW/7Md46j3+ETLVswhhxq7xmyJnaqcOEFw9A99a/QFgU/O3+xoipmFqdQ2jHL6yWU52eZQ
	c8UQ+oKZzN1wPTclu+QSIKKcBR6RKC7CeXPis20CMkDnS573GoU9BGkJpgsEroHXBVVkv0y85Ih
	/KurGHt3UEQvoW9lMEN74RlNtrDVJ6OJx3cz+2Wt7VJ5D7t6CTzKk52mLFut/My3ImNU
X-Received: by 2002:a05:6402:1e91:b0:6c1:e2ba:70e0 with SMTP id 4fb4d7f45d1cf-6cb3576d43cmr62758a12.32.1797464414465;
        Wed, 16 Dec 2026 15:40:14 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:a])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28675sm2215923a12.20.2026.12.16.15.40.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 15:40:13 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Shuah Khan <shuah@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	Slawomir Stepien <sst@poczta.fm>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	kernel-team@cloudflare.com,
	Tianyi Gao <tianyi.gao@linux.dev>,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [RFC PATCH net-next 0/4] veth: do not copy a kmalloced head for XDP_PASS and XDP_DROP
Date: Wed, 16 Dec 2026 23:40:04 +0000
Message-ID: <cover.1797463846.git.tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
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

The tx_extra_headroom series [1] reserves XDP_PACKET_HEADROOM in a
locally generated skb when the veth peer has XDP. But native XDP on
veth still copies the skb into the page_pool before the program runs,
because skb_head_is_locked() is true for a kmalloced head.

Only XDP_TX and XDP_REDIRECT need the head in a page, because the
xdp_frame takes a page reference on it. This series copies a kmalloced
head after the program, and only for these two actions. XDP_PASS and
XDP_DROP no longer copy.

The benchmark runs on a Xeon E5-2640 v4, with v4 of [1] on net-next at
b297340771f7. The host sends UDP to a network namespace through a veth
pair, with native XDP on the namespace side. All numbers come from one
kernel, with the veth.ko of [1] and the veth.ko of this series loaded in
turn. Details of the artifacts are in [2].

test                 [1]        this series
XDP_PASS, 64B UDP    239 kpps   257 kpps (+7.8%)
XDP_PASS, 1400B UDP  226 kpps   251 kpps (+11.2%)
XDP_DROP, 64B UDP    412 kpps   448 kpps (+8.6%)
XDP_DROP, 1400B UDP  376 kpps   427 kpps (+13.4%)

Patch 1 keeps skb_shared_info aligned in skb_pp_cow_data() when the
headroom is not a multiple of SMP_CACHE_BYTES. Patch 3 needs this,
because it copies the head with the headroom that the program left.
Patch 2 moves the xdp_buff setup into a helper, and patch 3 moves the
copy. Patch 4 extends veth.sh. Its XDP_PASS case needs the headroom
from [1].

When the copy fails on XDP_REDIRECT, the target that the redirect
helper stored in bpf_redirect_info stays until the next redirect. The
same happens today when a program calls a redirect helper and returns
XDP_PASS or XDP_DROP.

A local Sashiko review found that veth_xdp_rcv_skb() keeps
skb_shinfo()->meta_len after XDP_PASS when the program sets no metadata.
If the program moved the start of the packet, the old length then covers
the wrong bytes. veth already does this today for an skb with a page
frag head. For a kmalloced head, the copy used to reset meta_len. This
series keeps it, as veth does for a page frag head. Clearing meta_len
would break metadata that passes through veth today, so this series
leaves it as is.

[1] https://lore.kernel.org/all/cover.1796916434.git.tianyi@cloudflare.com/
[2] https://github.com/tgao-cf/tx-extra-headroom-bench/tree/veth-xdp-kmalloc-head

---
Slawomir Stepien and Maciej Fijalkowski's generic skb XDP handling for
veth RFC [3] also removes this copy, but it changes how veth sends
XDP_TX and XDP_REDIRECT. This series keeps the xdp_frame path and
changes veth.c and one line of skb_pp_cow_data(). If [3] lands later,
it can drop veth_xdp_copy_head().

[3] https://lore.kernel.org/all/20261110101941.1059662-1-sst@poczta.fm/

Tianyi Gao (4):
  net: keep skb_shared_info aligned in skb_pp_cow_data()
  veth: move the xdp_buff setup out of veth_convert_skb_to_xdp_buff()
  veth: copy a kmalloced head only for XDP_TX and XDP_REDIRECT
  selftests: net: veth: test native XDP with a kmalloced head

 drivers/net/veth.c                  | 77 +++++++++++++++++++++++------
 net/core/skbuff.c                   |  2 +-
 tools/testing/selftests/net/veth.sh | 40 +++++++++++++++
 3 files changed, 103 insertions(+), 16 deletions(-)


base-commit: 8bfefbc8a65696fc8ce2beb5b981bc3bfb298a7b
-- 
2.56.0

