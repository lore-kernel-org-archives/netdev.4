Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265609;
	b=5YZAfPsP4TWT6TlNU8a0V4oZi19h8v7pMx4ajwihnikJmTdcd2pZWqILtrTn/1e9agyO
	 DvgwJaLwunEf/wxNX65So5UCOfsKtMxyvpeoAUi+20W9z/VOBVMtwVwjnOzYK6d6bX4A/
	 +YX7wokKjn/qxnn9hqR9LeGnUlVh2OHQc/ElG+LA1Le0hSIDSBaJzg8kCXVy7LAseprsr
	 YDM6Q38lcNvgrfTKCFwwmMISGDrx/QxqhpioCiqAwZZsfS/3+/ipXJP++r2W27eolzjwV
	 SWu16uLHcEfM8AK80m9pTps5eBzKC/+mfw2KlrDnFqMUymYdoq0WONC2beppqodkY9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=5CgpWv5/9B+w7GMl7z5KpJkAIVRnGQqCqdIZAVkRxVg=;
	b=ikuSIBjyjdPoXD8+FkTcp/jC474NM0ksa6BIoXDLAXKkD1yorFajcwgQtEcW/jY9u/Vd
	 kVyxcEaeujcSpZcQBGpar07izo0xkH3GHpoIvCcyhOkUdQ2JPIvQwf/s221quKw5vkkWI
	 FhF9n63rO4Rv8E9bU6/kaUx/P/3SB2WN3bcNm9Q00aItz7XBg25soRAhpY21iqtBQ0+rS
	 K92YDnTzgThU4shy+dcN3VYPhsRryhniaSbanHOHQhTCiS+M03FaBGqp0oR/5MGH/NegP
	 696Y3vdwbQ9GZ+iNBW4zufg/DFBDGFP5EB89cv9uFgwlFULB4Dxg+coh6W9SLpMNJUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rg9i2nwj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045DA606A337
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 02:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 045DA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rg9i2nwj
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c378567fefso289063e87.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 18:40:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796265606; cv=none;
        d=google.com; s=arc-20260327;
        b=qddkEqgNzlX3g2fEcdbzlsQB8QU3/a6vdMifOusB1BumC5r4TqAALNRUI8DasyEQp5
         YpWsyN3oCTo3W7uR46NcjHV/yVwJx8clBAZRIKVicbBHCEf/o7uFUj5eAuVCgqCrAoMm
         xQ13QygUQYnlmtiyfkdTgh2FPDHsJSaVgwvM93CaztoJ1AedM5VVcg7SdWbwVgDj9svO
         IE3kIln5+YyYq6FuPxGnC54JAyTgyG5ySYIJZOM3rWB8rhN1n5xvoRw8qxFGN8rsC5LM
         JfUt8NG0LJDlocNnJji4ZjzuWg9A2g8y8gMDDKtO6MBy2NYgsmD7NdRagUpt+kBBt9n7
         RZ5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5CgpWv5/9B+w7GMl7z5KpJkAIVRnGQqCqdIZAVkRxVg=;
        fh=iQ/rVX2Ov70y+kNkmjkio/9h+JNyRvcEnlVHV3+8LZQ=;
        b=MHlKuJETkh7yc9nj+YVTcreIOAO0XrwmGYHhawHoL3d1VD+7T/F7j98WP+3dL31jdw
         an4cO4WEli/OiOAKI8EaasVsMf58M80a5wvKZTkxL/KsjpAPuPjVoFCvCXH6Z9VNVr0o
         T8UroHq0b5J2w/Ksn6ho9K4V3PSklzZ7cTEzTLE/J40U18IYrDGjd61BT+6b8S/tBrir
         vmrioeM4LIx7eLRDynZSgT56tr64XIdysvt0wCcpUMHNFPNCgAY/QZEr/zQqZIbaadTa
         di3fBDaNKD2G88nKbcY0loncanjHA/pdOZX+J/XEA6fJ82s92FD+nRaiHRWHsc6PZqin
         1Lng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796265606; x=1796870406; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5CgpWv5/9B+w7GMl7z5KpJkAIVRnGQqCqdIZAVkRxVg=;
        b=Rg9i2nwjfrndOG//G6QcF1TB/zW3oDX3UCVIuadxovQQiHX0imnfVrxSrqSctsICqI
         7V/t8UOwkSX38KzigpNntih+O/dX9XQOs8BIinUHXpxKgGqdDeVXjbL3U7fBP7aYkJga
         s6/krzLV8BXBY9WksOltV9iug55fZWnaPN2frj2B2yWQw/OW1Rn6DfU9U0Z6uHeHSmqw
         FG8Q4AvPylawF3WTMgAStaJYw40Gg/z50ZSGLgU+MICgxEw3zqVgDCdfxlwIbqnOF1iZ
         rhM7/ojde73n+nGGkWJuH2mpMK49S8Ss2F2HyvTBOKyH2wneu4cj4iMVZQhTQb3bLS6s
         6sVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265606; x=1796870406;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5CgpWv5/9B+w7GMl7z5KpJkAIVRnGQqCqdIZAVkRxVg=;
        b=KKLLLeHnxVVuZZ452NP7gd7pP6dBy9EPB1Ac1LjGJCiYZemIv2li+b0cvZ2yiJYU36
         60oGUKqoGsbBPuzaBnlR1zT4zfgqLxYpzeWYPjrDCEj9gggsq4hexz92CsRgVHUitlEY
         wKSkFuUkdzeR0Fp5EqF5acmtZUxja1/OmWY1W7glZ9Xp6qXgdu9Yg5gjzIV9vKMYbW8g
         fOCU/iCoNa6pdYN8yQRdTrJ84Ejt9Lna+2T/F2N0vihEFccI24MNeMJ4qg+Bp3m7MJIK
         AgJaPtS+RCmenflpJgwbZrvsIy3RH8kQooCamYhHD0iKKevcyx7ekJZZ4ioGuMThzJsd
         a+dA==
X-Gm-Message-State: APuU4Z9MUAZjMTL5WLjA4bFfBrJ4+97Xo8hfMEh5vVXHbyJds8L/NSIu
	jawwjJdr1ZJBBjMY8oSgTwupjd6gt1oU7ij5r86AQZN0vpbHb/+ZHkylDL5Q2Tdj8VA8iOk7lz4
	PHSQzUp0QRYzwQqPdbA8M3PqKWC25M4YXKmUaMxKQ1mBjdZgWJLmwE1Lglrg=
X-Gm-Gg: AZFdTZdsUv1l9SMFbSPGAGIXj42ptt7LxvpwZEC6or+WThNs8tHOKAOYDCnCrpsZOJ1
	+SPgucgJCvYPbyN6EyyKJISVmxslrcEfXI7/K6KDmk7T0d/vfKeTPSds0eH/vwfSqBE79fVVdyD
	1FEtzBYQvwFwot5v1/DY4LXhhemWcC19iWw+ZaSbClj9dQ0PSiUkjJkt+9EDRU6N/UnRW0K3QJP
	WooYwnWEVrZO02SN3nnrM23qG/4MwpJOem8SRiztoevGuAwoUENra/7PQZtYzJpZjQhpLT/hNqj
	aVQQbMx3JY05d3QyHfsetp6eaUYm3pe6vSqjzFYGNDFf/sxeM6OdxHnYFONXBgMMPj4PH5jlHsS
	wwCy8tRNkGKyHbRI9titJ95HmBCEkQVosncXTI2FHFQEC895qjcwUXSVjLF7Lugkg84mdTw5ybv
	kFSgV2v42NMEf/7VWU7s/0p/Uflha0xOWo2z+OD/gsTedtz1v45jG/L6HjdZea6G5xwrGIwkhTy
	cvC0RmUTZliocg3+o3+WmfyeRw823Q8M9Q=
X-Received: by 2002:a05:6512:1111:b0:5bf:a172:db47 with SMTP id
 2adb3069b0e04-5c1bc7fbf6emr12441297e87.16.1796265605852; Wed, 02 Dec 2026
 18:40:05 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124175824.60470-1-tianyi@cloudflare.com> <20261124175824.60470-7-tianyi@cloudflare.com>
In-Reply-To: <20261124175824.60470-7-tianyi@cloudflare.com>
From: Willem de Bruijn <willemb@google.com>
Date: Wed, 2 Dec 2026 21:39:28 -0500
X-Gm-Features: Aa3M54pUL0-_11ekcuK48zGg6OaMwC5q2CpQbcdMNCK3nvuwc624w4MnzMOnqHk
Message-ID: <CA+FuTSfgrjqro7OqikziNVXZBKzuTtYPV3C9fGC4DT6iJ5XK1g@mail.gmail.com>
Subject: Re: [PATCH net-next v3 06/11] bpf, tcx: Set tx_extra_headroom from a
 decl tag on egress programs
To: Tianyi Gao <tianyi@cloudflare.com>
Cc: netdev@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Simon Horman <horms@kernel.org>, David Keogh <dkeogh@amazon.com>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	David Woodhouse <dwmw2@infradead.org>, Dragos Tatulea <dtatulea@nvidia.com>, 
	Nimrod Oren <noren@nvidia.com>, Alasdair McWilliam <alasdair@mcwilliam.dev>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Magnus Karlsson <magnus.karlsson@intel.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, Alexei Starovoitov <ast@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Donald Hunter <donald.hunter@gmail.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Shuah Khan <shuah@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Breno Leitao <leitao@debian.org>, 
	=?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>, 
	Danielle Ratson <danieller@nvidia.com>, Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	kernel-team@cloudflare.com, nh-open-source@amazon.com, 
	Stephen Hemminger <stephen@networkplumber.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	"Remy D. Farley" <one-d-wide@protonmail.com>, Amery Hung <ameryhung@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Andy Roulin <aroulin@nvidia.com>, 
	Anil Kaushik <anilkaushikwireless@gmail.com>, Demos Ra <demosthenes.ra@gmail.com>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Hangbin Liu <hangbin.liu@linux.dev>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Joe Damato <joe@dama.to>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Li RongQing <lirongqing@baidu.com>, 
	Louis Scalbert <louis.scalbert@6wind.com>, Marc Kleine-Budde <mkl@pengutronix.de>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Martin Karsten <mkarsten@uwaterloo.ca>, 
	Matt Bobrowski <mattbobrowski@google.com>, Michael Bommarito <michael.bommarito@gmail.com>, 
	Nikolay Aleksandrov <razor@blackwall.org>, Runyu Xiao <runyu.xiao@seu.edu.cn>, Song Liu <song@kernel.org>, 
	Thorsten Leemhuis <linux@leemhuis.info>, Wang Zhan <wang.zhan@smartx.com>, 
	Yonghong Song <yonghong.song@linux.dev>, Zhou Qiuyue <n0ps1edzz@gmail.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Jeff Layton <jlayton@kernel.org>, 
	Tianyi Gao <tianyi.gao@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 12:59=E2=80=AFPM Tianyi Gao <tianyi@cloudflare.com>=
 wrote:
>
> A program at TC egress can push headers, for example to encapsulate a
> packet. A locally generated UDP, raw or AF_PACKET packet gets only
> LL_RESERVED_SPACE() of headroom, so bpf_skb_adjust_room() reallocates
> every such packet.
>
> The kernel cannot know how many bytes a program pushes. Let the program
> declare it with a BTF decl tag on its main function:
>
>         SEC("tcx/egress")
>         __attribute__((btf_decl_tag("tx_extra_headroom:64")))
>         int prog(struct __sk_buff *skb)
>
> The verifier parses the tag when the program is loaded, as it does for
> "exception_callback:", and stores the value in struct bpf_prog_aux. The
> new field fills a hole after freplace_link_cnt, so struct bpf_prog_aux
> does not grow. The verifier rejects the program if the tag does not
> parse or exceeds NETDEV_TX_EXTRA_HEADROOM_MAX (512 bytes).
> tx_extra_headroom is then recalculated with
> netdev_update_tx_extra_headroom() under RTNL whenever an egress program
> is attached, detached or replaced.
>
> The egress programs of a device run one after another, so the headers
> that they push can add up. Their tags are summed and added to the
> headroom for XDP on the veth peer. The total is capped at
> NETDEV_TX_EXTRA_HEADROOM_MAX.
>
> Tags on programs at tcx ingress, on tail call targets and on freplace
> programs are ignored, like "exception_callback:" on subprogs. An ingress
> program does not see transmitted packets. A tail call target or a
> freplace program is never attached at tcx, so its tag is never added.
> The tag on the attached program covers the whole chain.
>
> Only tcx is supported. A cls_bpf filter is attached to a tc block,
> which can be shared by several devices.
>
> Suggested-by: Dragos Tatulea <dtatulea@nvidia.com>
> Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>

This probably needs an Ack from the BPF maintainers.

Same for patch 8 which is all tools/testing/selftests/bpf
