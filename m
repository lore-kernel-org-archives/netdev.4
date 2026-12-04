Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409166;
	b=nqCS3BLNhwParQN4dEmVq7Q3umBGivDa5PLsdr6d8y0+RoKhtfDJOzwG78mfaxlw5QY8
	 QF5EDFO6yUKN64EA72bOMVEFeQAr0kW7wHYxApUqKReNBLPRqPUulfrpyCqGFnGikNgv3
	 zO4U4rKRwShm6SD02ui9JK2ZsuYtE2LnSWyixpUDIrRrIOtlqqhw/0BheXTKT6CV/9Soj
	 K1VitDOF6UBbIERcWm05uOWTj1lp2Tb/f+8jKkmZftuZRc//mpd9AlN0maykvBCMYLZID
	 g8YmMkoES5F+IzMjmHqSR5xTO6tQ9ZJ3q7UTyWH7HLsxl1HM0yvEwWNfKyMlGKXYR/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=i05hiOgsQoNRRZR9tIGJRQ6QOI0MT0sJjheix72uSLY=;
	b=yirsEki9f7E7T0VK2dYKV6BFt4Dnn9qk/ytlNXTP75sJWcpTePBJLp2d3CyFVjocw6UD
	 J78xDaRtIzKBhCf0gDsu41M42dWkIQ6eA9rY5eZQUfeP1Zu0+7eD4kiDb09Wu9XUvwmtp
	 FeCXlYuDLsKZHAmd4MeJRO9VdD5XyQrkrtIsV27gdtWjGbGv6bsYqthulFTfl6xlqSbGL
	 OeB3NfiaHAHwuq99Pfdo8VJUtD7sO06NCAq5RVwJv2K3t4WpjDXW0tcIR01ReSZl6bxLG
	 RBtuLkYftJV5/Ar/fhyp9ELfaliOd1FL7uMYueatuyBwHIy7kDdBxYIPCV2S9vD7zDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WPXGQ3hx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91B1606A32F
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 18:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B91B1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WPXGQ3hx
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so686a12.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:32:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409164; cv=none;
        d=google.com; s=arc-20260327;
        b=QSMZegCTNu0IqfVTi+9Nbb7CwLYf3IarncxZdW9doK1dtfnOZFyUAsmaCn2n2rMQH2
         OJwq5UklUjhEOuTXoJ2jDteq3A4g1gGKKHSo386hwIIf0cKO8ofjKR7QO1Uv3MDkmIYI
         YO+GwoTf1yqbYEKXaSLK7uHZtOnBs9k+88cs9D4+T0zAB5km71nfzhRWDKVaprR/zvOj
         UaGAoRJKIRwgkSFM47SPaRkCn4dztibsuhg/gFAdq1Qmd4IMHXTgjxtaLm+na1Q3czH+
         KGldC5a5407K3CaOTXjyAVazGk3brsl+y7ydeIQcaeJ270KMTLMFF/qHxu4iW497fkcK
         07PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=i05hiOgsQoNRRZR9tIGJRQ6QOI0MT0sJjheix72uSLY=;
        fh=11bw4lRRNZ9t72EeX5ACafCpgbysXkIgLqkBoNJtylc=;
        b=mb4aQBf7O4QA/suTN2SKOaf/ThN4Jv61b/0jW7mQn3lyrGcHe1VYbfPbcrbGqoAnA8
         0+xzeCDFr59dMTsYGHntMyD23dEWouEQCVi2a4NK02tWjUq5LtrIdAoxSbrW+QJI3XZs
         2yZxJP0xXYcIKsTXzYYqaLL1DQn6L3JgRvLYrRa3nte1AjkJjaxI1dFHb3Wkwpy91HOi
         C+WmVKwWs6HSH15tuvDGD4/nJQKxkeTIvkASI9VcQOppFG29p0dYkq1EK9QNVmR509kt
         KCVIr6yBeRTCo309gUwDm722COvjeGayjsWEwzjwIFuhl06POqO0kzkDgETm238oVqLN
         D3OA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796409164; x=1797013964; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i05hiOgsQoNRRZR9tIGJRQ6QOI0MT0sJjheix72uSLY=;
        b=WPXGQ3hxOZje5TDmQI8l4GlLzI/inIjUWjDTiczV0l1VeYuSDW1hRBLdzaIT4P3E64
         6C/L7lltIOQb9xWTbpQS4rlTjg4+TVqfy28ojXP67Pph6ORgLzCS4riBjN0b8wovqYr2
         DXQA+Fpi3e9kdMfdEth7PeJtk9SuANvbrp30CEjX7cf3ZHOrRfGoQB1DjtwgHYvhMwiB
         7J59uZwqT6zfAJxo5m6ous7ttHnt7Yr+9RNuQQPO0j6njitRtdqbGbjIaDFNISECZzvk
         iONv53ESW9ov6WbcXbGBXdmuSyuS/glRzAuW5j5cmtd2ATPYOpcnLQksJzVBMXVkMOK1
         BzpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409164; x=1797013964;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i05hiOgsQoNRRZR9tIGJRQ6QOI0MT0sJjheix72uSLY=;
        b=Cqg3YXmszlvhTQ6S/gK94FnOYq6xjOY2nzqkOZyC4rL/O1MBpk0m6WvMzW0p8/Dk0f
         PBP+bIxegSBlCa0H0lbrEPpo1eBkHH8ywr+pSRh6V6+YZRPjTXhOVYYfmGaVZFDY11Ye
         93l99drvmdUl4IWEWtiexhtDXpK/S9ZF4/0UTWTdeQgtSirDZ00On9LuCAQ+4Gzz/0ch
         Xq67R6QSJ88kQdryGFAhl7MiCWTamLMpGN6LEhb1Egic1GTNgBD5LG59Wfc46qsNl9me
         7QMjMdr2u0iyMlkwkv8cCZe6XbSzy2r9nCDmr7shwCvqRNIyXuZ8cl6PINDhZdoXW/NB
         sl/g==
X-Gm-Message-State: APuU4Z+zjMijCSgVgjuyhf/6hAYu4zRFInfnJ0dhPaasFWDLoeRhSlvz
	Yza+GSTgq0WRM96jx7iYT2lsnuc5J3SmUwtXpPU2j8YTFAtF65k01MzcOnJYcrt21NNRhNUQ/Pa
	ruNvmRCJMcc/qrqMu4eftM7pX2SLn6Yv0Pq2oScvy
X-Gm-Gg: AZFdTZfsWMi+yE51dEvF6EeB+DLaM+z0hzzrtWlbFATXGMZt7If8XeaH083yAq8ELx4
	NfQG0o6lGuo+Lqv96k4gb3BSmzuyJgVLhu504ND0FfOPYr9ZCgKhI9KuHRfY2+GRuIrnICPrhRp
	PuMs0RmMGrfMQP576qn1fdsk5+5VEWp4RXPnT+gFx9ICbXzYTxs2KBQ1i6Zm4zpIzGFAxrMn2yn
	m3EjTvPNVSC7D0wRRt4fLPoy4WmZYzspTceBDVKggAuLS5C7QN1FGd7egT71N3y+1bcdxHObL9T
	OcqZgXFo/2oQ1omEacSKslKKtunZZoPCLM+BpxWsJx09v3f72PaMIvGg+25ehAeiwnqA5++ajFu
	WiF7U0P14DO9xFh6CrMti2LMLB9kXDODD6M5s2Q6hT53aIoAH51E9n72QPWxOyS5yd613GHbg7Q
	bhwb8hTsoN1IwofpbKsj+SXTU0NCYdyXyuY/w83qhKMd+UH+A=
X-Received: by 2002:a05:6402:4593:b0:6bc:c262:802c with SMTP id
 4fb4d7f45d1cf-6bcd85cec7dmr7277a12.31.1796409163653; Fri, 04 Dec 2026
 10:32:43 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <808e0a7c2cbb252654d1d55368858b774cf48853.1796329894.git.tavip@google.com>
In-Reply-To: <808e0a7c2cbb252654d1d55368858b774cf48853.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:32:32 -0800
X-Gm-Features: Aa3M54qei4p4hCn-rbgAtkmQ4HuOl2Ih6SBrDQ2UH4Xd3swYWvnW33WjQMT_vFs
Message-ID: <CAHS8izPSM_EZhCXePdDMcgMck_0+_Pt1HcjDykrUGERYhdueCg@mail.gmail.com>
Subject: Re: [PATCH net 02/10] net: gro: reset unreadable and pp_recycle in napi_reuse_skb
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> Drivers using napi_get_frags() and napi_gro_frags() cache and reuse the
> fragmentless head sk_buff on napi->skb whenever incoming fragments merge
> into an existing GRO flow. When an unreadable or page_pool-backed skb is
> cached and later reused for a normal readable packet (for instance across
> queue reconfiguration or shared NAPI instances), leaving skb->unreadable
> and skb->pp_recycle set on napi->skb leaks stale state onto subsequent
> packets, corrupting readability checks and causing skb_gro_receive() to
> refuse GRO merges due to mismatched pp_recycle state.
>
> Reset skb->unreadable and skb->pp_recycle in napi_reuse_skb().
>
> This issue was found by code inspection while developing per-socket
> devmem RX and reproduced and verified with the accompanying net_test
> KUnit tests.
>
> Fixes: 6a5bcd84e886 ("page_pool: Allow drivers to hint on SKB recycling")
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  net/core/gro.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/net/core/gro.c b/net/core/gro.c
> index fb730017fd3ba..c1d07bca1b4eb 100644
> --- a/net/core/gro.c
> +++ b/net/core/gro.c
> @@ -697,6 +697,8 @@ static void napi_reuse_skb(struct napi_struct *napi, =
struct sk_buff *skb)
>
>         skb->encapsulation =3D 0;
>         skb->ip_summed =3D CHECKSUM_NONE;
> +       skb->unreadable =3D 0;
> +       skb->pp_recycle =3D 0;
>

LGTM for napi_reuse_skb() =E2=80=94 definitely needed (e.g. gve_rx_dqo can =
reuse
napi_get_frags() on copy-on-demand without marking pp_recycle).

Side note while we're in gro.c: AFAICT skb_gro_receive() (and
gro_list_prepare()) only checks p->pp_recycle !=3D skb->pp_recycle and
doesn't check skb_frags_readable(p) !=3D skb_frags_readable(skb). If a
shared NAPI or driver ever puts readable pp_recycle=3D1 and unreadable
pp_recycle=3D1 segments of the same flow through GRO, they could still get
merged into a mixed-readability skb/frag_list (which also matters for
patch 5). Probably worth a separate check in skb_gro_receive() too.

Reviewed-by: Mina Almasry <almasrymina@google.com>

--=20
Thanks,
Mina
