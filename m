Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934655;
	b=oyEy/wExs/D2BW7kba949LH9auWNR515vx21SR22DbrDGKK3DQJ767pvk0TGzY5CFfAp
	 LfaLZHcAZkdfXszv1quApQtLDgAoh246o8Ei3ViNRASO3Xj3CcClGPg6UUBZvUIJzZME6
	 cMm7UnRkd6eceLYdzUr2w/FQ+oHylRCImMY7E+GxMPa8+2oeeHncShJOjoZBAGhB0rKSr
	 fGuq9f45mWmx5hsMG2VvwWQnX+XRiJFYEDOwYhTXarprQvKka36vTqCCrh9agS153rwaO
	 M/3PjXvp8rvKMGqfSsALuNiHeqIsS/QMeI3DcNrzcCl0xCKehKXHMoKG5fV4lxFUGXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qTu4Agk0N8qTMjRBpfcvzy1QK1e3gh6nVPMSJPllZo8=;
	b=1YBSUr5k6Pr1Baez48utWRu1qCb3UoCiNPFiALDVh6yrfEojK9WXUziuoLNmedYFTkTs
	 MoQcnPdXmchSM8METqeq76xe8kR0EjUKj7tPSYZPfICLswdPvhALTzjU6J66bjTF4zowg
	 X6eVlhbLdrAXkzj6O5b5Z8gD4UzdUnF4uoGjeCzljf3u9NAMEjITgi48LQHpe+JQdOGfM
	 5cJPEZ8r5hlSVURBSBbhJAo71WF+wYvb2W32vG2+NsMTn8dDUD8iq35HLubgTelIt9tK9
	 Y4AU3utOSnR9aRo/+WYseOXGKIk2j2VetaI21xCrXbMTFWTwf/iImYGUlbIcE4uqfWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=W8ck8nuY;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82873606A32E
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82873606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=W8ck8nuY
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so226378a12.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:30:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796934654; x=1797539454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qTu4Agk0N8qTMjRBpfcvzy1QK1e3gh6nVPMSJPllZo8=;
        b=W8ck8nuYljAla94vvbQzOXYJtSC8LXBC8OiWvN+nkPrB8okYl+KOODQxIZxhdrsGIV
         L7GdfNUMRLoQLaSf8owb0dT5Q4P/c9BuhSpLaYORfLODrLdzYdXoTK6how0qr434VcaK
         7MEYf4LRGH+T4wyygQxzYJxY8c730fPJVd43pJGVnEz2+wEfpU2XyW5UFqPCUO1sD4ql
         J16c7vUw0ZQrTT7UhMkeZR268XqT+xYGAaR7XG8NonPZCCdT/deDgI7HoCtyusrlsF7W
         YxSwWHihzcQbBqd3rOA0c5DaTsg++qyTBBUZB/TCWuuenVu9Hnn0FwVftYqUdRySLGUh
         rfOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934654; x=1797539454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qTu4Agk0N8qTMjRBpfcvzy1QK1e3gh6nVPMSJPllZo8=;
        b=WCvOUyD025Ru/O41IeGlFxGPmLgeCaOr5wzWTyFWJ2OfkVPytbf5K1OoSXsx+7z31C
         BPmeNfjc2VkRsFPd/85QbVSBv3Sgll+EaMLpcv8Vidd2zOPdNrC0vqve2WuGpuqvzgAA
         em+IyNDDCg78heAvol7bOJWUp1ELjRaI4wMmihkkHVLUFvtu5Nw6/SkKnYmsn7d8x0/j
         f7t3RAist7CKTQmcoICCVDCPa07X6GB7Og5drzFe9rnmcnUI4/kdeqV/nW3oyYiYCt/J
         vlLMA8U/RxpjjYD2Ut1MHDLIoQw2SHF3wZw4qXM0dceKnf7mESJr75fqKJCP4TcTBhkR
         hj3Q==
X-Gm-Message-State: AB4q+uF9mVLhE4aEyd+W8A9PSXFGu76zY8L+GDuNXMKC7OjBskwmlgO+
	RHxVG2sZ/ahEEaLhwN8Hs319VmD0ezXE4R5NmI/s2UwEevrWhVo1oVIV2sG8EvAtzbCYsRHBspO
	8CNzL630=
X-Gm-Gg: AZFdTZdl0854EphdpNUwMQVgH3/EHDJ73oiEbAXhvHEV+zgwLcQco7+8I7RKZbvBDiF
	TERdliBse+m4ePGQ/cGMCjFwc72KvNgmG0xo+kAiwOOfRto9KYcdTPgGOdF+QwvPhFeO0K0r1HQ
	cZmgCigob9392K6H84DsLaUDc3efDKOC1Hr+K1eW9J/0eJA4iA44utZi8iZ1/Yj4eosRzpye7Dv
	48elNk0ICMzNxw1ZfT7IziL1kPEmyQ99a0O5tIlOunZ11X+/1zPQScZJHNcERKlmrKKtpCHQlIq
	2ysZKtkTVmROb/+wcbZoxIC53zSFP9X0+FQbZ/7ApG07w2CJtV4cBAUFZdqN6aKcI9R8zkk6mHP
	4H7gb2np1gdG1t73xs5RDdqUp1nvv2mRJC9Il0a1nJtw8ti6czeju5PbiIQ75GhH+hGr2vLnrgG
	vSB+HpagtvIemqeYnJ8kdvG2X2OOg8tHsUWMrVohUtFmFfxkUdN+TKMbYTQDrPVTPSNZ1Trnhb1
	m9UyBbXWQiD9YrpYfPPV7wePgjmv9YLNqAxq/iv4Fl2hqhhNkSFd7iNvXZ+rwbGPrLLv3wiiLmn
	tv3WT1wqhacI0KcPvpUU5ByAd57XHgSRMXXalwNlVE09U4U=
X-Received: by 2002:a05:6402:a0c7:b0:6ba:649a:62e0 with SMTP id 4fb4d7f45d1cf-6c16c6c50b4mr292489a12.28.1796934653085;
        Thu, 10 Dec 2026 12:30:53 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:2])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5591sm155984a12.2.2026.12.10.12.30.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 12:30:51 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	David Keogh <dkeogh@amazon.com>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Nimrod Oren <noren@nvidia.com>,
	Alasdair McWilliam <alasdair@mcwilliam.dev>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Alexei Starovoitov <ast@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Breno Leitao <leitao@debian.org>,
	=?UTF-8?q?Asbj=C3=B8rn=20Sloth=20T=C3=B8nnesen?= <ast@fiberby.net>,
	Danielle Ratson <danieller@nvidia.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kernel-team@cloudflare.com,
	nh-open-source@amazon.com,
	Stephen Hemminger <stephen@networkplumber.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	"Remy D. Farley" <one-d-wide@protonmail.com>,
	Amery Hung <ameryhung@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Roulin <aroulin@nvidia.com>,
	Anil Kaushik <anilkaushikwireless@gmail.com>,
	Demos Ra <demosthenes.ra@gmail.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Joe Damato <joe@dama.to>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Li RongQing <lirongqing@baidu.com>,
	Louis Scalbert <louis.scalbert@6wind.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Martin Karsten <mkarsten@uwaterloo.ca>,
	Matt Bobrowski <mattbobrowski@google.com>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Song Liu <song@kernel.org>,
	Thorsten Leemhuis <linux@leemhuis.info>,
	Wang Zhan <wang.zhan@smartx.com>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zhou Qiuyue <n0ps1edzz@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Jeff Layton <jlayton@kernel.org>,
	Tianyi Gao <tianyi.gao@linux.dev>,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [PATCH net-next v4 07/13] libbpf: Add __tx_extra_headroom() macro
Date: Thu, 10 Dec 2026 20:30:10 +0000
Message-ID: <634b8c2dc142d585b868f8b96ec5aa803899ce10.1796916434.git.tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796916434.git.tianyi@cloudflare.com>
References: <cover.1796916434.git.tianyi@cloudflare.com>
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

Add a __tx_extra_headroom() macro for the "tx_extra_headroom:<bytes>"
decl tag, so that a program at tcx egress can declare its headroom like
this:

	SEC("tcx/egress")
	__tx_extra_headroom(64)
	int prog(struct __sk_buff *skb)

The argument goes into the tag as written, so it must be a decimal
number. Name the macro in netdevices.rst.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
v4:
- New patch.
---
 Documentation/networking/netdevices.rst | 2 ++
 tools/lib/bpf/bpf_helpers.h             | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/Documentation/networking/netdevices.rst b/Documentation/networking/netdevices.rst
index c44e380b7e1b..2c886d5d4393 100644
--- a/Documentation/networking/netdevices.rst
+++ b/Documentation/networking/netdevices.rst
@@ -490,6 +490,8 @@ main function. The value is a decimal number of bytes:
   __attribute__((btf_decl_tag("tx_extra_headroom:64")))
   int prog(struct __sk_buff *skb)
 
+libbpf provides ``__tx_extra_headroom(64)`` for this tag.
+
 The tag of the attached program covers the whole tail call chain. Tags on
 tail call targets, freplace programs and programs at tcx ingress are
 ignored. Loading a program whose tag is above 512 or does not parse fails
diff --git a/tools/lib/bpf/bpf_helpers.h b/tools/lib/bpf/bpf_helpers.h
index 9d160b5b9c0e..c31a8837ac5e 100644
--- a/tools/lib/bpf/bpf_helpers.h
+++ b/tools/lib/bpf/bpf_helpers.h
@@ -217,6 +217,8 @@ enum libbpf_tristate {
 #define __arg_trusted __attribute((btf_decl_tag("arg:trusted")))
 #define __arg_untrusted __attribute((btf_decl_tag("arg:untrusted")))
 #define __arg_arena __attribute((btf_decl_tag("arg:arena")))
+#define __tx_extra_headroom(bytes) \
+	__attribute__((btf_decl_tag("tx_extra_headroom:" #bytes)))
 
 #ifndef ___bpf_concat
 #define ___bpf_concat(a, b) a ## b
-- 
2.56.0

