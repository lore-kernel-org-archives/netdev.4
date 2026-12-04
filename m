Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409500;
	b=1JQDgJDOm5W6sCt/NbSwwVmckDfNi2Hc248dfe8DV7XlztLmClhhJHYtUfAVm5ozkIwP
	 SvbeeBvyktMv/M8A3NyL+kaqtCaxHnjZ52MAahloPdRKFZbiT2qL9zGbTnRhiu8Wo7tKw
	 7+qt7RxVzrT42rZiD855oqZRzqY54Aymb7G0LeBXMjwNN5IlngBvC22A4VgQPcyXR5I7I
	 +0mC+29wXXiCfdOe6Qs8V5LqQCO5IgSJmSi2ZUFvKRWHpaa5MuhIW2DMR5Ah2mYrAxBCq
	 c6C/GvWNaJ+8/CFvvvofvZEe4S6yX0xn+dMLEi4GaMjWoSUOeFHo7va5NC0uE1Aa/Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=OlT6szo4XzpAjUZc6TfXMPlKkDWhqvS7WLHTvuzJiaU=;
	b=sFzet3d01Se43WxYUBhpxTzdCLHemNvGRPW4Y/StLbbXoJbSw2nxhQASw4sNcIEvbYrh
	 /Zqr+y6Nx6la+BxBy7FuDORlyD3g6iC5BKTrz1wbhQry/fW9SdRhqw+q7pui83nytRXA+
	 JmWq/6+wDEjrxzLgYU2DHfmtp2JmsfvGd9aeo2UBKP4rmhox+MJroUkRT0HNkfYSuBpBe
	 WZYJzZx9OIFAki9DBkhxnI7D6FcL6Tt+tI2MTCx6aL2YgitgZVNRvBjyNxL1vf50GByEJ
	 qDb1vzy5FJSACt2+gKeiz/jldUIieDFZkCJhG9sA9tS+TqkcSocYiJ9l1Zsa9ypwVtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZXOFNuqZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64CE2606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 18:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64CE2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZXOFNuqZ
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1ae7fc5681dso286c88.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:38:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409498; cv=none;
        d=google.com; s=arc-20260327;
        b=S7XFQfiL0/MkUAQ2GZCUJwBTVkAGPWPIntguaB71YIV8xlc4qT7yzm7l2AkwY0obu0
         Rh9PSZvKc+C+78hTdO0Niwb1f9VvRrxbXsgpn50aufY3zbFk9lJamkzl+wv76knSo2pu
         NgpGKXkW+GtEDrzSN/dIotOe5m3rxxZFiJcnWOvAFNYH3xk6PtmJM+aLkG4CH+NvSnHy
         f2M6wmk1Sj+xysFZr6+J5Jx5/0htfh4/UslINbfDULBPutPP5CJUSuUSpdGBN1XKO/KY
         66+2tgir9uvAvPoNZi2AC1K5nRD4q5wnCl0Szq1ghwBRDlcLF+RuU9vSFQTrZIyR/wfB
         USsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OlT6szo4XzpAjUZc6TfXMPlKkDWhqvS7WLHTvuzJiaU=;
        fh=11bw4lRRNZ9t72EeX5ACafCpgbysXkIgLqkBoNJtylc=;
        b=hSZPMEoho949mNT7fJiyuP43RxqWqRNy7jdng7nLNeflnip5AAfUE03HUyvMgz72LY
         aPIObUBFDYm8L/Rtb1sBK4Z3y9SodG9JEPzocEYMPxeKAfaiDr0se68y5MIfFBIjG9Uu
         iEseFPy8kXrHEjMNuvoE0x5bTGAxy8ZOz7bA7oq1qdadI2eyvZ0+wPqNCreoh/RHht0V
         W8bc4Jgoe9MjJTc/iIa0oWcdDROYfag2ZO7CPIURjcF8gS5+w1+efbQrwgsnBfgnc3JW
         gTNA+1nhEiKF6nkUGx4aVd9RWEPL8fGWgMBCVo+3ZdoklLb2btveATxq/JU3sBISCSSv
         vRWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796409498; x=1797014298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OlT6szo4XzpAjUZc6TfXMPlKkDWhqvS7WLHTvuzJiaU=;
        b=ZXOFNuqZ1Cs44daow3oW2M1/bnLuc9UpG8vGhx+sPUg2h5ICFBJZ5kNjbVLvauOypM
         OswzWNfA6jWM5iD4qNlxP09wg2FR5NKMcaNdKln5cQh65kgMDEu+ERjB6+HKkS2/GZeh
         /3Y0aEdN/Ua9MWodp1uSec3fmBDntx6KE7spd6XYRItzI1gDA3JjIc5af1GzQbj/XluL
         GM4T3+d29Gm7zX7UWiLJ9wxGeMzDjfNblioZAU/ZS595SAvzc0pKSI8M0Txxn6ObMdg4
         kwRDHwK144e8S/t9N2gKlo69SOjDj8F87b/LM2oYReCzEwtIW/uJT6sJQ5MfjxmcOBJ/
         60SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409498; x=1797014298;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OlT6szo4XzpAjUZc6TfXMPlKkDWhqvS7WLHTvuzJiaU=;
        b=SDsjjNxmEqURLUky2oxIhcmy4SsRAil5UnwjF1vAJVe/rSz9Qs+JSpy2k9qnjAKtvD
         V06kwlKsgJftxj2tJ27JbwJeU7eOdJkqjUSrgBHq6GnfNjMFO9HUpFAqrXalUTpW6Uux
         7HHBjkO1ZT7A8KHKTbFG9pM9rRE7rqe0QpZQwslchjUfWatt27JdE4oTK8buB5F4/bt9
         Bz89MmbD+ZXU+jqQgSzyZPdzErubi1cxQxZXOZOQceUQzZfLKPXVT83z34RvtPYX0VOv
         zj5FsWBklHvIWmfhScDpM6kLNtCFnc+fr8hQoVa3KrHjdIWzlZMin0D3hSXU18XGgCi1
         xYDw==
X-Gm-Message-State: APuU4Z9njORwvr+uZfaCPbbL2PNmuUWZc//39PS7fVx9GxaDxKOJ4RhN
	H8rZhNthwjAzKBIZtzhLUofVOz4j3ifLZgBf+IEugOjZ0CCOQQMUXyjqMELZ2c0Iah8IBHMpU4K
	xTXeJV+RkMh9zAWYhhLbQ8TuhgAs3yS5TNh40OuWd
X-Gm-Gg: AZFdTZdaq63sBC04O9Kh29clHXIZMOQMxq5V7EwFEQ+Brhd4nEyT1oV7tQnesiXBoFD
	xiZfVGzSdFnH9cU3wPl3ujSXSOsiHq7Ptpa/6P+JW11tuwwM3ifA+XzvzvTsHpPQNWXz6Rw2IjL
	liAWSySWdq/CEYw/RDh+8tX5nr5jRef4qQjwuSb3bGfE9MHAtG7zP0Acxm99A58dciuPlml/DZ7
	qSzmjh+qLNGrLvdQsDOlNQrU5j993gT499fb4CyCaShii9Dz4KbXcUh/Xyha2KLt9ywqg5BqSHb
	mZXbpvUrdrwmdLckPdCd8LiXzyE65GwvvA81bwiPD3gpOga1yAznmcKgJh1mdM7smkeiFTPGfFU
	UndmOWy3m5RAtytOxsZSwuNHyC9IvUjgThvs8A0oKStW5TaYcaCCZOQveLEzw1dBN2GzJgP6szr
	kyIqGVoEQFEqrsWS7mYyX2RJLQCBV+vpT6TVPzXSOwjJfaFSg=
X-Received: by 2002:a05:701a:c9d4:10b0:1b5:d73e:afbb with SMTP id
 a92af1059eb24-1b5deedb700mr31225c88.6.1796409497609; Fri, 04 Dec 2026
 10:38:17 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <26a527b0c0dc802b38a8a25081a101b4e3263841.1796329894.git.tavip@google.com>
In-Reply-To: <26a527b0c0dc802b38a8a25081a101b4e3263841.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:38:01 -0800
X-Gm-Features: Aa3M54p0N9FGbPiI3WdvAvbeY6nHyopToFd4AWzgulBlW-_uNbEnncyyWJI3758
Message-ID: <CAHS8izPw=qOtHNvWQAA=2KwmaB97y4VmKhcMmyrr_3-hCA9=4A@mail.gmail.com>
Subject: Re: [PATCH net 03/10] inet: frag: reject fragments with mixed
 readability in reassembly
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
> A reassembled skb keeps the head fragment's unreadable bit while chaining
> subsequent fragments onto frag_list. Upper-layer socket receive paths
> dispatch based on skb_frags_readable() of the head skb (for example,
> tcp_recvmsg_locked() routes to skb_copy_datagram_msg() vs.
> tcp_recvmsg_dmabuf()), and require uniform readability across all
> frag_list entries. Mixing readable and unreadable fragments in the same
> reassembly queue (for example, when fragments split across a devmem queue
> and a normal queue, or when a size-threshold spill places only larger
> fragments in unreadable netmem) produces a mixed-readability reassembled
> skb that fails on delivery with -EFAULT or -ENODEV.
>
> Reject a fragment in inet_frag_queue_insert() when its readability
> differs from the fragments already in the queue, mirroring
> IPFRAG_MIXED_SECPATH, while continuing to allow uniformly unreadable
> fragments to reassemble. Also propagate head->unreadable to the wrapper
> skb allocated by inet_frag_reasm_prepare() when the first fragment
> already carries a frag_list.
>
> This issue was found by code inspection while developing per-socket
> devmem RX and reproduced and verified with the accompanying net_test
> KUnit tests.
>
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  include/net/inet_frag.h  |  1 +
>  net/ipv4/inet_fragment.c | 13 ++++++++++---
>  2 files changed, 11 insertions(+), 3 deletions(-)
>
> diff --git a/include/net/inet_frag.h b/include/net/inet_frag.h
> index c1fb419a9cf03..668cb042b36b3 100644
> --- a/include/net/inet_frag.h
> +++ b/include/net/inet_frag.h
> @@ -175,6 +175,7 @@ extern const u8 ip_frag_ecn_table[16];
>  #define IPFRAG_OVERLAP 2
>  #define IPFRAG_MIXED_SECPATH   3
>  #define IPFRAG_TOOBIG  4
> +#define IPFRAG_MIXED_READABILITY       5
>
>  /* Max sum of the truesize of fragments in a queue. This keeps the sums
>   * done in inet_frag_reasm_prepare() and inet_frag_reasm_finish() well
> diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
> index f330d0a398233..caf07cf1a411c 100644
> --- a/net/ipv4/inet_fragment.c
> +++ b/net/ipv4/inet_fragment.c
> @@ -444,9 +444,15 @@ int inet_frag_queue_insert(struct inet_frag_queue *q=
, struct sk_buff *skb,
>  {
>         struct sk_buff *last =3D q->fragments_tail;
>
> -       /* The reassembled skb keeps the first fragment's secpath. */
> -       if (last && !secpath_equal(last, skb))
> -               return IPFRAG_MIXED_SECPATH;
> +       /* The reassembled skb keeps the first fragment's secpath and
> +        * readability state.
> +        */
> +       if (last) {
> +               if (!secpath_equal(last, skb))
> +                       return IPFRAG_MIXED_SECPATH;
> +               if (skb_frags_readable(last) !=3D skb_frags_readable(skb)=
)
> +                       return IPFRAG_MIXED_READABILITY;
> +       }
>

I think this regresses io_uring zcrx for fragmented TCP datagrams?
Unlike tcp_recvmsg_locked() / tcp_recvmsg_dmabuf(), io_zcrx_recv_skb()
-> io_zcrx_recv_frag() actually handles readability per-frag (it falls
back to io_zcrx_copy_frag() when !skb_frag_is_net_iov(frag)) and walks
frag_list recursively. I don't think we want to regress that.

--=20
Thanks,
Mina
