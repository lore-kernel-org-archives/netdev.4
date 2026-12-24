Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138121;
	b=K33eAp5s521xINVkIlVbUCbAkHqFAarBFO4/3evLJXzwC+0YCKxoYNh3it34Mcv5NlVx
	 iPZEutjPazLvS78N+VNHculOKPOWY2Z6mZm3ehX/bCHRtKld+24CANRzc3Bs6AwgNCSg0
	 zFCIWEHdyrTx4OLjmyT/mTGNgTU15bXbsEjBGSBkGCTj3q6RHU/K7e3XCv3/zubiSxVvF
	 mS9gHTgrKfEJdro8nzsWoywcQVF7aBN7m5Qxk1biAUlWG4GbSwisdk/FGKmEKLzrMIqcC
	 ltrRv08vjMgF4oARNnvJieNOmRd5MclZpXLpzUfUnC5LHsck5S/bRqGsYRzdi441Vuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kznjedaZWlzFWppNARePNnmU8BNmgQelGgWLrraaMlc=;
	b=1DXqEkAyrYPs4TPIWgVyZZrRo/Ow0vuN6S9zi+UffP2JqSa3QD04rns4Gy0hP9Erm6cq
	 iwLiky6FIIF2LIzAy26iUU5X/ov6B7Pe2rWj6SYz9a+/gfuIluxlOdb8Dh9t7L9sc8ILI
	 +nDO1tHHYZyZZ4hdBu/Q7dHqXhTfylfSNcOh84xul0s7eDC1O9W9yZxroZ5SBO1qIdm+B
	 emY7Yp++WQfQC9a4Ua718xijpJ0LPr/HmMuFP0AJ4hm0QBgOy/1xb/jS2DesuuoOIJ+Xa
	 fsLY86fzhsd50lkiuNblmiyNGMtOkdBIPFMlKkyeH6NaiUd56bdXpAhxpswlvV6vu8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MALPL6T0;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1BC606A6AC
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 18:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A1BC606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MALPL6T0
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso19175225e9.3
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 10:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798138118; x=1798742918; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kznjedaZWlzFWppNARePNnmU8BNmgQelGgWLrraaMlc=;
        b=MALPL6T0RYdEcIme66chIo1LIzTCViUnWLOPmCGQdttZA6MjQC+c/fxdbcLK8Q5Yv2
         PaV/vO8cQqqCVVOirykLqm7HLXl1a4TOMAdQvszyF9Jw7WsqUT/9cSC/g99HkcjcGDTz
         rCBaXp/YF0OI4L0Vt9S4Y0TIch8VuRsr3n2f0K6ZAQOlk9+U8ZAKtFNq8Pgk1Ka4RWcr
         cNI079CrEuT2QbOGauqOQoMSOz9OxYXo01KY9z1HERsaVB3+OMEvIH3sihKtAdf2Z6pZ
         n0JyVj+GcmtbWIQD9gPzU2r1X1h5zkeNbpKGsScEZ4CusjSDuevf9BY6KXJLLSTSR82N
         9J7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798138118; x=1798742918;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kznjedaZWlzFWppNARePNnmU8BNmgQelGgWLrraaMlc=;
        b=mB5szoz/5arPDFsmagMN9vCd0RswFUjnRBrsGpexA08e0WV2Knk9wEeH7l68s+AQCo
         kzEUEj/0RrKCGu/LsfxYqWR+/jyNg4tQ2O6onsNjoN6v7Uo9cHkUhbvTL7OI+cYWDis2
         +RrmUF/C+xdVsp+QQxYv2pKNOLmClDP4j8LXXD0dWT5+Yif2W63NGDoyvN7s92Y3zJNo
         7tNia0005LUUbu8tkwNadfoUKlYjrRmVjrLTeA4DUtwuL27KNLSTB10eDt7KP/Tbt4Gu
         aAAbSR3M41WnOgImSpBfT5gv+TsXxXWDcmgfYNz1KWcdubI6RWyW+Qk/HLs/312lelon
         kdPg==
X-Forwarded-Encrypted: i=1; AL+hErGgC1oJozv3xK1ZFc9GlOPmuvY/Ud/zZOEzAoOl5iSGRF8f1Jv65V4QN+vo1Q5js2JgZ19ohDY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSWVsygewBmp3sGM2Mnh1GvqCsdx46xwsuexKHUjkSoJnYSyZX
	vtDSt+S8F3WARu142ICYjRrtIaMBIUQ2j58whqzPin8f5jUMQsoWgzV7
X-Gm-Gg: AZFdTZdK+CovuTSjN/mcGJuhFjC+34fDm0EXNzhcMchFy89O0HW8q4wMwVcZl5ZSKng
	NzDT948rWZo2WBTWNC5xkA2OnaMNYOFEh93DpI9F2osY1giBd4X0bjf3YHTMW90EX5HRX4/Q8ik
	aB5sdGxjOl6UJ5x+y/35rVoqcUHUlkhDrYf0BeArBaxtdafAS0HyyumT41GNWU25w5fWRzGYNz9
	npo/boH2U0VWMfskWB7gmmg0U4whsZrImnip00UxFEK3X8lOz9eS/3yiguxMhYapVpwqFPc28Gv
	MvsgYC2R7OPrbCaW4fiIJmqSVzKZSez+qwLvvYUCgLWctEPd/iaqBGrj7k8jb29YzNXEfvCc5Y6
	M4SqbapZOa/wRK0WxrPvEg1UEfTKYtqF2bJldQUNtKvjJQIOx03BrhDb+OMakNUi3h+dfBW7+hQ
	Tp6SV/wTZ0TNkKk52N9HxRyh6+oPwaZDlrWe9FF5xaU2OiFNqMYNh0gh3cMrryq3eCCie7OBu7I
	Xx2/s9HBTYWClIy5Y6fTmXQhw6YeWwBlb5niWuMYrJ4bsyJDTa+O3fliGkgXgacLRQnWSMc8u3A
	pda0baCy76GuD57lmF2kp3ruHr4B84ah4zoTAZyNGuw7RBBlDQYSCAE3r8KM0A==
X-Received: by 2002:a05:600c:3e0b:b0:4bd:ca55:7194 with SMTP id 5b1f17b1804b1-4bdcf8e81ecmr168095605e9.33.1798138117837;
        Thu, 24 Dec 2026 10:48:37 -0800 (PST)
Received: from [192.168.18.21] ([46.197.185.164])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a372csm13304829f8f.16.2026.12.24.10.48.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 10:48:36 -0800 (PST)
Message-ID: <ba880cf1-b59b-4d55-94dd-41117f58a2ed@gmail.com>
Date: Thu, 24 Dec 2026 21:48:35 +0300
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC net-next] net: quic: add initial inet_diag support
To: Xin Long <lucien.xin@gmail.com>
Cc: Svyatoslav Nikolenko <nsvatoslav515@gmail.com>, quic@lists.linux.dev,
 netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, linux-kernel@vger.kernel.org
References: <20261224100620.33781-1-nsvatoslav515@gmail.com>
 <950bd8d6-3fbc-46bf-901d-4dbe494840d1@gmail.com>
 <CADvbK_cz5Jfcm4YiVrnsZ6BSPjmsx=QtmF1-EOdWMLJBUc2KKg@mail.gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <CADvbK_cz5Jfcm4YiVrnsZ6BSPjmsx=QtmF1-EOdWMLJBUc2KKg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/24/26 20:22, Xin Long wrote:
> On Thu, Dec 24, 2026 at 7:38 AM Ömer Mete Kaya <omermetekaya0@gmail.com> wrote:
>>
>>
>>
>> On 12/24/26 13:06, Svyatoslav Nikolenko wrote:
>>> Add initial inet_diag support for IPPROTO_QUIC (261) in net/quic/diag.c,
>>> implementing dump, dump_one, and get_info callbacks alongside the
>>> autoload alias (2-261) and a hidden INET_QUIC_DIAG Kconfig option that
>>> tracks INET_DIAG && IP_QUIC. Export the six hash helpers in
>>> net/quic/common.c via EXPORT_SYMBOL_GPL() so quic_diag.ko can link as
>>> a separate module.
>>>
>>> Build- and MODPOST-tested with CONFIG_INET_QUIC_DIAG=m,
>>> CONFIG_IP_QUIC=m, and CONFIG_INET_DIAG=y. Module metadata verified via
>>> modinfo (alias net-pf-16-proto-4-type-2-261, license GPL, depends quic).
>>> Not runtime-tested yet because quic_hash() and quic_unhash() are still
>>> stubs in this tree and bind()/accept() are not wired up, leaving lhash
>>> and chash empty.
>>>
>>> Signed-off-by: Svyatoslav Nikolenko <nsvatoslav515@gmail.com>
>>
>>
>> Hi Svyatoslav,
>>
>> Thanks for working on this.
>>
>>> ---
>>> Since the tables stay empty on this tree, I couldn't test this with
>>> live sockets yet. I know Xin's repo is further ahead. If you want me to
>>> rebase and test it there, just let me know which branch.
>>
>> main in https://github.com/lxin/quic works for that.
>>
> 
> Right, that's the branch we're actively working on, so it's better to
> develop there at the time.
> 
> The modules/ folder follows the same directory structure as the upstream
> kernel tree for QUIC, so it'll be pretty easy to adapt your patch for
> net-next later.
> 
>>>
>>> A few things I wasn't sure about:
>>> - Should the six EXPORT_SYMBOL_GPL() lines in net/quic/common.c stay
>>>   here, or go into the patch that adds the hash helpers?
>>
>> I would keep them here, as diag.c is their only user.
>>
> 
> I'd suggest not exporting these directly. Instead, export
> quic_sock_lookup() for searching and dumping individual socket, and
> quic_get_sock() for dumping the socket table.
> 
> You may need to tweak the usk parameter check in quic_sock_lookup().
> 
> quic_get_sock() is already used for /proc dumps in protocol.c, so you can
> just follow a similar approach in the diag module.
> 
> Thanks.

Agreed, sounds better.

quic_sock_lookup() only covers connections. dump_one still needs a
lookup for listeners; quic_listen_sock_lookup() selects by ALPN and
SO_REUSEPORT, so it may return another socket.
Both helpers need a net argument, as they take it from usk and the
seq_file now. quic_get_sock() also keeps its position in the seq_file.
For link-local connections, passing idiag_if as sin6_scope_id is enough.
I tested this with a copy of quic_sock_lookup() without the usk check,
two connections with the same addresses and ports on different
interfaces were told apart. The v4-mapped conversion and the sk_family
check are still needed.

> 
>>> - Is leaving .idiag_info_size at 0 okay for now since there is no
>>>   struct quic_info yet?
>>
>> Yes. struct quic_info is uAPI and deserves its own patch.
>>
>>> - In quic_diag_lookup_one(), unbound sockets (sk_bound_dev_if == 0)
>>>   still match when idiag_if is set. Should dump_one be stricter?
>>
>> Yes for link-local addresses. QUIC keeps the scope ID in the path
>> address and does not set sk_bound_dev_if, so idiag_if is ignored there.
>> With two listeners on [fe80::1]:7000, one on d0 and one on d1, dump_one
>> returned the same socket for either interface, and even for an ifindex
>> that does not exist.
>>
>> quic_get_dev_if(sk, quic_path_saddr(paths, 0)) returns the right index for
>> both cases. Comparing idiag_if with that, and reporting it in
>> r->id.idiag_if (it is 0 now), fixes this. It needs one more export.
>>
>>> - Would you rather wait until quic_hash()/quic_unhash() land?
>>
>> Probably.
>>
>>>
>>>
>>>  net/quic/Kconfig  |   4 +
>>>  net/quic/Makefile |   3 +
>>>  net/quic/common.c |   6 +
>>>  net/quic/diag.c   | 341 ++++++++++++++++++++++++++++++++++++++++++++++
>>>  4 files changed, 354 insertions(+)
>>>  create mode 100644 net/quic/diag.c
>>>
>>> diff --git a/net/quic/Kconfig b/net/quic/Kconfig
>>> index 4df97f08ad67..caf7aeba7c95 100644
>>> --- a/net/quic/Kconfig
>>> +++ b/net/quic/Kconfig
>>> @@ -35,3 +35,7 @@ menuconfig IP_QUIC
>>>         kernel's dynamic debugging framework.
>>>
>>>         If in doubt, say N.
>>> +
>>> +config INET_QUIC_DIAG
>>> +     depends on INET_DIAG && IP_QUIC
>>> +     def_tristate INET_DIAG
>>> diff --git a/net/quic/Makefile b/net/quic/Makefile
>>> index 0f903f4a7ff1..2e94be6ba914 100644
>>> --- a/net/quic/Makefile
>>> +++ b/net/quic/Makefile
>>> @@ -4,6 +4,9 @@
>>>  #
>>>
>>>  obj-$(CONFIG_IP_QUIC) += quic.o
>>> +obj-$(CONFIG_INET_QUIC_DIAG) += quic_diag.o
>>>
>>>  quic-y := common.o family.o protocol.o socket.o stream.o connid.o path.o \
>>>         cong.o pnspace.o crypto.o timer.o packet.o
>>> +
>>> +quic_diag-y := diag.o
>>> diff --git a/net/quic/common.c b/net/quic/common.c
>>> index e13848f5a72d..95089ba3d802 100644
>>> --- a/net/quic/common.c
>>> +++ b/net/quic/common.c
>>> @@ -36,6 +36,7 @@ u32 quic_sock_hash_size(void)
>>>  {
>>>       return quic_hashinfo.chash.size;
>>>  }
>>> +EXPORT_SYMBOL_GPL(quic_sock_hash_size);
>>>
>>>  u32 quic_sock_hash(struct net *net, union quic_addr *s, union quic_addr *d)
>>>  {
>>> @@ -51,16 +52,19 @@ u32 quic_sock_hash(struct net *net, union quic_addr *s, union quic_addr *d)
>>>
>>>       return hash & (quic_sock_hash_size() - 1);
>>>  }
>>> +EXPORT_SYMBOL_GPL(quic_sock_hash);
>>>
>>>  struct quic_shash_head *quic_sock_head(u32 hash)
>>>  {
>>>       return &quic_hashinfo.chash.hash[hash];
>>>  }
>>> +EXPORT_SYMBOL_GPL(quic_sock_head);
>>>
>>>  u32 quic_listen_sock_hash_size(void)
>>>  {
>>>       return quic_hashinfo.lhash.size;
>>>  }
>>> +EXPORT_SYMBOL_GPL(quic_listen_sock_hash_size);
>>>
>>>  u32 quic_listen_sock_hash(struct net *net, u16 port)
>>>  {
>>> @@ -68,11 +72,13 @@ u32 quic_listen_sock_hash(struct net *net, u16 port)
>>>
>>>       return hash & (quic_listen_sock_hash_size() - 1);
>>>  }
>>> +EXPORT_SYMBOL_GPL(quic_listen_sock_hash);
>>>
>>>  struct quic_shash_head *quic_listen_sock_head(u32 hash)
>>>  {
>>>       return &quic_hashinfo.lhash.hash[hash];
>>>  }
>>> +EXPORT_SYMBOL_GPL(quic_listen_sock_head);
>>>
>>>  struct quic_shash_head *quic_source_conn_id_head(struct net *net, u8 *scid,
>>>                                                u32 len)
>>> diff --git a/net/quic/diag.c b/net/quic/diag.c
>>> new file mode 100644
>>> index 000000000000..0f768edb82c4
>>> --- /dev/null
>>> +++ b/net/quic/diag.c
>>> @@ -0,0 +1,341 @@
>>> +// SPDX-License-Identifier: GPL-2.0-or-later
>>> +/* QUIC kernel implementation
>>> + *
>>> + * This file is part of the QUIC kernel implementation
>>> + *
>>> + * These functions implement quic diag support.
>>> + *
>>> + * Written or modified by:
>>> + *    Svyatoslav Nikolenko <nsvatoslav515@gmail.com>
>>> + */
>>> +
>>> +#include <linux/module.h>
>>> +#include <linux/inet_diag.h>
>>> +#include <linux/sock_diag.h>
>>> +
>>> +#include "socket.h"
>>> +
>>> +struct quic_diag_dump_ctx {
>>> +     u32 slot;
>>> +     u32 num;
>>> +     u8 table;
>>> +};
>>> +
>>> +static bool quic_diag_addr_equal(const union quic_addr *a, const union quic_addr *b)
>>> +{
>>> +     if (a->sa.sa_family != b->sa.sa_family)
>>> +             return false;
>>> +
>>> +     if (a->sa.sa_family == AF_INET)
>>> +             return a->v4.sin_port == b->v4.sin_port &&
>>> +                    a->v4.sin_addr.s_addr == b->v4.sin_addr.s_addr;
>>> +
>>> +     if (a->sa.sa_family == AF_INET6)
>>> +             return a->v6.sin6_port == b->v6.sin6_port &&
>>> +                    ipv6_addr_equal(&a->v6.sin6_addr, &b->v6.sin6_addr);
>>> +
>>> +     return false;
>>> +}
>>> +
>>> +static struct sock *quic_diag_lookup_one(struct net *net,
>>> +                                      const struct inet_diag_req_v2 *req)
>>> +{
>>> +     union quic_addr saddr = {}, daddr = {};
>>> +     bool listen = !req->id.idiag_dport;
>>> +     struct quic_shash_head *head;
>>> +     struct hlist_nulls_node *node;
>>> +     struct sock *sk = NULL, *tmp;
>>> +     struct quic_path_group *paths;
>>> +     unsigned int hash, seq;
>>> +     bool match;
>>> +
>>> +     if (req->sdiag_family == AF_INET) {
>>> +             saddr.v4.sin_family = AF_INET;
>>> +             saddr.v4.sin_port = req->id.idiag_sport;
>>> +             saddr.v4.sin_addr.s_addr = req->id.idiag_src[0];
>>> +             daddr.v4.sin_family = AF_INET;
>>> +             daddr.v4.sin_port = req->id.idiag_dport;
>>> +             daddr.v4.sin_addr.s_addr = req->id.idiag_dst[0];
>>> +     } else if (req->sdiag_family == AF_INET6) {
>>> +             saddr.v6.sin6_family = AF_INET6;
>>> +             saddr.v6.sin6_port = req->id.idiag_sport;
>>> +             saddr.v6.sin6_addr = *(const struct in6_addr *)req->id.idiag_src;
>>
>> QUIC keeps a v4-mapped address as AF_INET in the path, so
>> quic_diag_addr_equal() never matches an AF_INET6 socket that uses IPv4.
>> For a listener bound to ::ffff:127.0.0.1, dump_one returns -ENOENT.
>>
>> Converting v4-mapped saddr and daddr to AF_INET before the lookup fixes
>> it, for both the hash and the comparison.
>>
>>> +             daddr.v6.sin6_family = AF_INET6;
>>> +             daddr.v6.sin6_port = req->id.idiag_dport;
>>> +             daddr.v6.sin6_addr = *(const struct in6_addr *)req->id.idiag_dst;
>>> +     } else {
>>> +             return NULL;
>>> +     }
>>> +
>>> +     if (listen) {
>>> +             hash = quic_listen_sock_hash(net, ntohs(req->id.idiag_sport));
>>> +             head = quic_listen_sock_head(hash);
>>> +     } else {
>>> +             hash = quic_sock_hash(net, &saddr, &daddr);
>>> +             head = quic_sock_head(hash);
>>> +     }
>>> +     rcu_read_lock();
>>> +begin:
>>> +     sk_nulls_for_each_rcu(tmp, node, &head->head) {
>>> +             if (net != sock_net(tmp))
>>> +                     continue;
>>
>> With that conversion, this should also check
>> tmp->sk_family == req->sdiag_family. Otherwise an AF_INET6 request can
>> return an AF_INET socket with the same addresses.
>>
>>> +             if (req->id.idiag_if && tmp->sk_bound_dev_if &&
>>> +                 tmp->sk_bound_dev_if != req->id.idiag_if)
>>> +                     continue;
>>> +             paths = quic_paths(tmp);
>>> +             do {
>>> +                     seq = read_seqcount_begin(&paths->path_seq);
>>> +                     match = quic_diag_addr_equal(quic_path_saddr(paths, 0), &saddr);
>>> +                     if (match && !listen)
>>> +                             match = quic_diag_addr_equal(quic_path_daddr(paths, 0),
>>> +                                                          &daddr);
>>> +             } while (read_seqcount_retry(&paths->path_seq, seq));
>>> +
>>> +             if (match) {
>>> +                     sk = tmp;
>>> +                     break;
>>> +             }
>>> +     }
>>> +
>>> +     if (!sk && get_nulls_value(node) != hash)
>>> +             goto begin;
>>> +
>>> +     if (sk && unlikely(!refcount_inc_not_zero(&sk->sk_refcnt)))
>>> +             sk = NULL;
>>> +
>>> +     rcu_read_unlock();
>>> +     return sk;
>>> +}
>>> +
>>> +static int quic_diag_dump_table(struct sk_buff *skb,
>>> +                             struct netlink_callback *cb,
>>> +                             const struct inet_diag_req_v2 *r,
>>> +                             struct net *net, bool net_admin,
>>> +                             struct quic_diag_dump_ctx *ctx,
>>> +                             bool listen)
>>> +{
>>> +     u32 size, slot, s_slot, num, s_num;
>>> +     struct quic_shash_head *head;
>>> +     struct hlist_nulls_node *node;
>>> +     struct quic_path_group *paths;
>>> +     union quic_addr sa, da;
>>> +     unsigned int seq;
>>> +     __be16 sport, dport;
>>> +     struct sock *sk;
>>> +     int err;
>>> +
>>> +     if (listen)
>>> +             size = quic_listen_sock_hash_size();
>>> +     else
>>> +             size = quic_sock_hash_size();
>>> +
>>> +     s_slot = ctx->slot;
>>> +     s_num = ctx->num;
>>> +
>>> +     for (slot = s_slot; slot < size; s_num = 0, slot++) {
>>> +             num = 0;
>>> +             if (listen)
>>> +                     head = quic_listen_sock_head(slot);
>>> +             else
>>> +                     head = quic_sock_head(slot);
>>> +
>>> +             if (hlist_nulls_empty(&head->head))
>>> +                     continue;
>>> +
>>> +             spin_lock_bh(&head->lock);
>>> +             sk_nulls_for_each(sk, node, &head->head) {
>>> +                     if (net != sock_net(sk))
>>> +                             continue;
>>> +                     if (num < s_num)
>>> +                             goto next;
>>> +                     if (!(r->idiag_states & (1 << sk->sk_state)))
>>> +                             goto next;
>>> +                     if (r->sdiag_family != AF_UNSPEC &&
>>> +                         sk->sk_family != r->sdiag_family)
>>> +                             goto next;
>>> +                     if (r->id.idiag_sport || r->id.idiag_dport) {
>>> +                             paths = quic_paths(sk);
>>> +                             do {
>>> +                                     seq = read_seqcount_begin(&paths->path_seq);
>>> +                                     sa = *quic_path_saddr(paths, 0);
>>> +                                     if (!listen)
>>> +                                             da = *quic_path_daddr(paths, 0);
>>> +                             } while (read_seqcount_retry(&paths->path_seq, seq));
>>> +
>>> +                             if (sa.sa.sa_family == AF_INET)
>>> +                                     sport = sa.v4.sin_port;
>>> +                             else if (sa.sa.sa_family == AF_INET6)
>>> +                                     sport = sa.v6.sin6_port;
>>> +                             else
>>> +                                     sport = 0;
>>> +
>>> +                             if (listen)
>>> +                                     dport = 0;
>>> +                             else if (da.sa.sa_family == AF_INET)
>>> +                                     dport = da.v4.sin_port;
>>> +                             else if (da.sa.sa_family == AF_INET6)
>>> +                                     dport = da.v6.sin6_port;
>>> +                             else
>>> +                                     dport = 0;
>>> +
>>> +                             if ((r->id.idiag_sport && r->id.idiag_sport != sport) ||
>>> +                                 (r->id.idiag_dport && r->id.idiag_dport != dport))
>>> +                                     goto next;
>>> +                     }
>>> +                     if (!inet_diag_bc_sk(cb->data, sk))
>>> +                             goto next;
>>
>> inet_diag_bc_sk() reads the local port from inet_num, and the local IPv4
>> address from inet_rcv_saddr. QUIC sets neither, so a filter like
>> "sport >= 5001" returns nothing for a listener on port 5001.
>>
>> This is a bug in quic_set_sk_addr() and not in your patch. I sent a fix:
>> https://github.com/lxin/quic/pull/191
>>
>>
>>> +                     err = inet_sk_diag_fill(sk, NULL, skb, cb, r, NLM_F_MULTI, net_admin);
>>> +                     if (err < 0) {
>>> +                             spin_unlock_bh(&head->lock);
>>> +                             ctx->slot = slot;
>>> +                             ctx->num = num;
>>> +                             return err;
>>> +                     }
>>> +next:
>>> +                     num++;
>>> +             }
>>> +             spin_unlock_bh(&head->lock);
>>> +     }
>>> +     return 0;
>>> +}
>>> +
>>> +static void quic_diag_dump(struct sk_buff *skb, struct netlink_callback *cb,
>>> +                        const struct inet_diag_req_v2 *r)
>>> +{
>>> +     bool net_admin = netlink_net_capable(cb->skb, CAP_NET_ADMIN);
>>> +     struct net *net = sock_net(skb->sk);
>>> +     struct quic_diag_dump_ctx *ctx = (void *)cb->ctx;
>>> +
>>> +     BUILD_BUG_ON(sizeof(*ctx) > sizeof(cb->ctx));
>>> +
>>> +     if (ctx->table == 0) {
>>> +             if (quic_diag_dump_table(skb, cb, r, net, net_admin,
>>> +                                      ctx, true) < 0)
>>> +                     return;
>>> +             ctx->slot = 0;
>>> +             ctx->num = 0;
>>> +             ctx->table = 1;
>>> +     }
>>> +     if (ctx->table == 1) {
>>> +             if (quic_diag_dump_table(skb, cb, r, net, net_admin,
>>> +                                      ctx, false) < 0)
>>> +                     return;
>>> +             ctx->table = 2;
>>> +     }
>>> +}
>>> +
>>> +static int quic_diag_dump_one(struct netlink_callback *cb,
>>> +                           const struct inet_diag_req_v2 *req)
>>> +{
>>> +     struct sk_buff *in_skb = cb->skb;
>>> +     struct sock *sk = NULL;
>>> +     struct sk_buff *rep;
>>> +     struct net *net;
>>> +     int err;
>>> +
>>> +     net = sock_net(in_skb->sk);
>>> +     if (req->sdiag_family != AF_INET && req->sdiag_family != AF_INET6)
>>> +             return -EINVAL;
>>> +
>>> +     sk = quic_diag_lookup_one(net, req);
>>> +
>>> +     err = -ENOENT;
>>> +     if (!sk)
>>> +             goto out_nosk;
>>> +
>>> +     err = sock_diag_check_cookie(sk, req->id.idiag_cookie);
>>> +     if (err)
>>> +             goto out;
>>> +
>>> +     err = -ENOMEM;
>>> +     rep = nlmsg_new(nla_total_size(sizeof(struct inet_diag_msg)) +
>>> +                     inet_diag_msg_attrs_size() +
>>> +                     nla_total_size(sizeof(struct inet_diag_meminfo)) + 64,
>>> +                     GFP_KERNEL);
>>> +     if (!rep)
>>> +             goto out;
>>> +
>>> +     err = inet_sk_diag_fill(sk, NULL, rep, cb, req, 0,
>>> +                             netlink_net_capable(in_skb, CAP_NET_ADMIN));
>>> +     if (err < 0) {
>>> +             WARN_ON(err == -EMSGSIZE);
>>> +             kfree_skb(rep);
>>> +             goto out;
>>> +     }
>>> +     err = nlmsg_unicast(net->diag_nlsk, rep, NETLINK_CB(in_skb).portid);
>>> +
>>> +out:
>>> +     if (sk)
>>> +             sock_put(sk);
>>> +out_nosk:
>>> +     return err;
>>> +}
>>> +
>>> +static void quic_diag_get_info(struct sock *sk, struct inet_diag_msg *r,
>>> +                            void *info)
>>> +{
>>> +     struct quic_path_group *paths = quic_paths(sk);
>>> +     bool listening = quic_is_listen(sk);
>>> +     union quic_addr sa, da;
>>> +     unsigned int seq;
>>> +
>>> +     if (listening) {
>>> +             r->idiag_rqueue = READ_ONCE(sk->sk_ack_backlog);
>>> +             r->idiag_wqueue = READ_ONCE(sk->sk_max_ack_backlog);
>>> +     } else {
>>> +             r->idiag_rqueue = sk_rmem_alloc_get(sk);
>>> +             r->idiag_wqueue = sk_wmem_alloc_get(sk);
>>
>> Minor: /proc/net/quic uses sk_wmem_queued for the TX queue. It would be
>> good if both showed the same value.
>>
>>> +     }
>>> +
>>> +     do {
>>> +             seq = read_seqcount_begin(&paths->path_seq);
>>> +             sa = *quic_path_saddr(paths, 0);
>>> +             if (!listening)
>>> +                     da = *quic_path_daddr(paths, 0);
>>> +     } while (read_seqcount_retry(&paths->path_seq, seq));
>>> +
>>> +     if (sa.sa.sa_family == AF_INET) {
>>> +             r->id.idiag_sport = sa.v4.sin_port;
>>> +             memset(&r->id.idiag_src, 0, sizeof(r->id.idiag_src));
>>> +             r->id.idiag_src[0] = sa.v4.sin_addr.s_addr;
>>
>>
>> Same v4-mapped problem here: the message is AF_INET6, but only the first
>> 4 bytes are written, so ::ffff:127.0.0.1 is reported as 7f00:1::.
>>
>> With the fix above, inet_diag_msg_common_fill() already fills in all
>> addresses and ports correctly. The address part can then be dropped, and
>> this function only needs the queue sizes and idiag_if. I tested it with
>> all of these changes, and my cases pass.
>>
>> Thanks,
>> Ömer Mete
>>
>>> +     } else if (sa.sa.sa_family == AF_INET6) {
>>> +             r->id.idiag_sport = sa.v6.sin6_port;
>>> +             *(struct in6_addr *)r->id.idiag_src = sa.v6.sin6_addr;
>>> +     }
>>> +
>>> +     if (!listening) {
>>> +             if (da.sa.sa_family == AF_INET) {
>>> +                     r->id.idiag_dport = da.v4.sin_port;
>>> +                     memset(&r->id.idiag_dst, 0, sizeof(r->id.idiag_dst));
>>> +                     r->id.idiag_dst[0] = da.v4.sin_addr.s_addr;
>>> +             } else if (da.sa.sa_family == AF_INET6) {
>>> +                     r->id.idiag_dport = da.v6.sin6_port;
>>> +                     *(struct in6_addr *)r->id.idiag_dst = da.v6.sin6_addr;
>>> +             }
>>> +     }
>>> +}
>>> +
>>> +static const struct inet_diag_handler quic_diag_handler = {
>>> +     .owner = THIS_MODULE,
>>> +     .dump = quic_diag_dump,
>>> +     .dump_one = quic_diag_dump_one,
>>> +     .idiag_get_info = quic_diag_get_info,
>>> +     .idiag_type = IPPROTO_QUIC,
>>> +     .idiag_info_size = 0,
>>> +};
>>> +
>>> +static int __init quic_diag_init(void)
>>> +{
>>> +     return inet_diag_register(&quic_diag_handler);
>>> +}
>>> +
>>> +static void __exit quic_diag_exit(void)
>>> +{
>>> +     inet_diag_unregister(&quic_diag_handler);
>>> +}
>>> +
>>> +module_init(quic_diag_init);
>>> +module_exit(quic_diag_exit);
>>> +MODULE_LICENSE("GPL");
>>> +MODULE_DESCRIPTION("QUIC socket monitoring via SOCK_DIAG");
>>> +MODULE_ALIAS_NET_PF_PROTO_TYPE(PF_NETLINK, NETLINK_SOCK_DIAG, 2-261);
>>

