Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798824564;
	b=IK647j7FM+IbajhKS+si7RkqmVjhgjJNQ63PY+iCgbbUnISg2FC+bW003me3ICAljpZB
	 rJAdIYNoKhvfceYytpoCqOMl/4NI27DdLHvfrd28ECKV38MiBikLYo+OryEI6dz/ZBr0A
	 MWbXkoY88+0S5p8evs8UJ7ZEGYLdfJb1HvKrf2NjkaNA36joT7s+RgSLImqg7heCidJCZ
	 MXWTbAi91pRMnAaf0Kzndy3Bm7FxxvkivI7W+k2UfPPxYVJ2o2ADpTXt4Lpcf8m/LIgqF
	 +exg6e8vb1BHbT0EPvTLA+iUYvtffKep4KOFx/2sdxncGv6u6l2Yi5g6AUUvLiDLe0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798824564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wE7uzPM4iQs8DLWxeaPnzS+deva6eadQBDO+5jLN64g=;
	b=EP6wZ7ez1mduWlE3+3NoUtuQyO7sXII4xYTgdIAMoLiQRhcKyDLxWvfERT74R/pAy5SY
	 OiVt33OHu9fBC4FcmaL3ykF60fNey9Qnixtd/WZAo65/B/YsSZSzZscriE3taVc8m4LMo
	 SAXrSFw5urX4Lh7ThsjG0vHf9g25uoPAsOtQAKE8jjT0HmV6wLsWn/lzD7Gi5WpCntqTc
	 RulV60AF6qLxhxieDTJkZMsgGBb16KTeC+vl5RB6WFTVlaMNQADd94OYAs//iBQYrMX/P
	 SkpjGoV04kXnk0808sgNnAgIQSr3wnNE5/AM9p34/phBknEE2ohzKLq3tY1DJ0HhiYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H1PWeXZM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A44F6606A684
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 17:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A44F6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H1PWeXZM
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3c344338b16so83497631fa.0
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 09:29:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798824562; cv=none;
        d=google.com; s=arc-20260327;
        b=cqdCsBv1z5YlEFUVOzt02b+z8D/eMoKQrxYi+SCERP9Z1deyO5iZf7ceaLh4YCaIsj
         uDU0X9/qOBwGj9wcUqnnI3ppdERmp8oWAnkjx0MvVzxt3npjQs5ZSxeD4ebUk/v0yhi/
         otjTZB3tRiuW34Hc3UAIE3yUdILwzvE/lsiTagqENaWtTNEyrstNSj6aBiclipYdxqxx
         FlFp+T2xa77ZzM62PFkkHWwGRpaYqvXk7oZqcXVsh3aV+9F8xFp/vLI/Y5IoqMQV3pqT
         rBZSZOzpjuOZ0f+9UzzO06HBsSyOBcw+uCASzaI9EGdWDNhBN0TVLlSuGzFsuBpu8ZE1
         h8gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wE7uzPM4iQs8DLWxeaPnzS+deva6eadQBDO+5jLN64g=;
        fh=IEJRRRc+v9xs5fw0dd8vgXncJTWtNDjkBUWQlz491AM=;
        b=UsOD6bCRwmdJYHMZKdeM2SA+MCUaGgvpvDnq4iPsqiUImpXkTi3ibEUpGeOBEwV89R
         YqF8id6NmCMy7DQViOsjjml07n2j0frxyFZPHWsY7+ysA6ye7tobJ/CtVS/lNnjbb1ec
         vz/vcsXg5v4sH93yDeLhsFdPrrcFxO1Zea7pPz36GJ2dzaPGCa2Ke1e9y0JHX9K6K3iQ
         NKR976arFRVnqLCaUJEn/c/nCgsak88qVhHXZKke+CTY/Fycm3ucqKudqZDbAF5Zmse4
         nVQVzWumU1kT/lyYoQdwsgimKlYqOL+We89laV1AhgI0JSOl501cHXKxKgRdGlBOOlZT
         MvDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798824562; x=1799429362; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wE7uzPM4iQs8DLWxeaPnzS+deva6eadQBDO+5jLN64g=;
        b=H1PWeXZMsGZ2B2DRAykHOcWJDqN+CS0b0QIdO6CZj6ZDz/IuXlGTazqMD1rNlUsuqP
         jDDjfKAghghBcT/7KyF2IrtS9IN42B/ph3xtLfmNaXSmpyvN7Kw1Jmsu239I1mmwcy/v
         92L0BnwhYBUlkXdePVwbKIDSc7A+DJvxg9kYlKUpzabprRqvcxjcSJMI6KqfuoJmlHy+
         Z6RbHbkV2wMJYaRhePGc0XCzfzb0dxS/tZjsYGzjeU0k3/nIotgtpKx6OEL+MJQdnQ3/
         cSwegg2xMxD3MArResa7W6jPUr06TsD4MvXZQ/3+7x7oXt4g6es9CkhGwwg8GhRjj1g+
         S84A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798824562; x=1799429362;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wE7uzPM4iQs8DLWxeaPnzS+deva6eadQBDO+5jLN64g=;
        b=LsHxO4UHSuIf1GSQbq/oCMfQd62TzBm8dowSzng275/i3mNdbWu3DMXJwwkKructcy
         SOa0BM9Xfb1l0rmJbYnXGvs0I6Ai2ds7IDszZz8q9O4Rb+NRdUwrTUSfhMiNaTqN5iI7
         JOHB40uuJ5bmmtOKW9xFU+aK3vqqXKMtYOQ3BaGu33oroDcqJP0fQ6Srt5KMad6MVvWu
         oc0TMInjIufpWcbqnX40m4J227KBlhMbGUW4Jhyeku2MikJMEsNCPZ9Ik9z0Uz8B1WrD
         L1yX+BhhDGkQT08FcDJxZ2kSmQuR/PYBP66ObGmtv3vbanEtH2CXk5qqKBs7jCWsHdIB
         cEFQ==
X-Forwarded-Encrypted: i=1; AL+hErFXaKjzTmILUvG3GmWH2Ijb7o8EwaNoY9/IWGTRa1RW66iO98I0JlJOYqxbnrKSU1FNK184V50=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrjaX8N5qUphWkAXwhcEWPfNJJbyRfjzRxoxAp+I/hdhEWnw4a
	Psj0xK09zOHfQgBtcRLCGErXd6qoxP0boqITh13EEtGK8cwHbT+Vjh1MRsIwdsOy0Q3yezJpXD3
	VJwJ51863X5t+YpYw+A6RadupLAraAeMBhTPwdzYw
X-Gm-Gg: AZFdTZfIPgWMSCBbdZSjhGGIQGWYqHkLBL8L6ba4aYxLYtQYwUy0XcQ+9eoEB4X3ROf
	Ifp4ngpb11I5K0QJBUlPfvA5EDgRc9g2u21xOz4dMVCJoMN+pPwRny+4zJhUvOTk9f0W4UAuRBe
	Z8b2XRUBWr134wqrOlN/TtFyA6CpgvH+yHbTRQObEoFudpTD8RU+v7zWX+WhnqjvCcfGf5T5Qec
	c8XQfm2KkDfPRTpkkuVx5Q0a4pPXYBSISp4uDEMt4rdQ5/T+DDTzdwMoZ9Z+8LzJT0KC6wyZlEz
	05QARXBQOWGPLPxnJQaOqJYFsNJ5g0GFbT2QBxaFn8zeJLJYoD7vF54o2N6R38MbIKDPPR0up9G
	4hyc+aeDgyZ3A6o4FVhxhrY30/IYLP1fzvlSGFZeVqsB17SqYfZ/B0u/bwWkn5fzOAq46R6z//F
	1IorQzXC24wYGjpDtg/fyJEfJ1dDmhQHuHZLMfXy6HOBgPNhqenzmy+L1iuhgcIR0F4tlKdxcPQ
	uEB2MSjsajLjmmpgiISs3E1q4GA0Cm6w4rQEQ==
X-Received: by 2002:a05:651c:305a:b0:3cc:c3e5:6c3c with SMTP id
 38308e7fff4ca-3ccc3f4b731mr21505471fa.7.1798824561466; Fri, 01 Jan 2027
 09:29:21 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270101152516.J9hTMKOt-lkp@intel.com>
In-Reply-To: <20270101152516.J9hTMKOt-lkp@intel.com>
From: Willem de Bruijn <willemb@google.com>
Date: Fri, 1 Jan 2027 12:28:44 -0500
X-Gm-Features: Aa3M54qplPUjj4bpUcnTDsrj1YDtwpI3HuC97zkOnCT-qnMZjA5buGoIExcgvXk
Message-ID: <CA+FuTSeME32b9fT6SwWZRWJ2kypcOY0uToQjDz5pwTG5=s0nNw@mail.gmail.com>
Subject: Re: net/ipv6/ip6_flowlabel.c:213:1-20: fl_intern() asserts
 &ip6_fl_lock is held but lacks __must_hold(&ip6_fl_lock) or __must_hold_shared(&ip6_fl_lock)
To: kernel test robot <lkp@intel.com>
Cc: Maoyi Xie <maoyi.xie@ntu.edu.sg>, oe-kbuild-all@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>, 
	Network Development <netdev@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Jan 1, 2027 at 9:30=E2=80=AFAM kernel test robot <lkp@intel.com> wr=
ote:
>
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.gi=
t master
> head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
> commit: 7ce5556f255a680d80daa31b1cedecf7f89e2c22 ipv6: flowlabel: take ip=
6_fl_lock across mem_check and fl_intern
> date:   8 months ago
> config: hexagon-randconfig-r2105-20261231 (https://download.01.org/0day-c=
i/archive/20270101/20270101152516.J9hTMKOt-lkp@intel.com/config)
> compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 9=
8b2966e5ed3f91141d9dae4ebde87cb32d12a89)
>
> If you fix the issue in a separate patch/commit (i.e. not just a new vers=
ion of
> the same patch/commit), kindly add following tags
> | Fixes: 7ce5556f255a ("ipv6: flowlabel: take ip6_fl_lock across mem_chec=
k and fl_intern")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20270101152516.J9hTMKOt-l=
kp@intel.com/
>
> cocci warnings: (new ones prefixed by >>)
> >> net/ipv6/ip6_flowlabel.c:213:1-20: fl_intern() asserts &ip6_fl_lock is=
 held but lacks __must_hold(&ip6_fl_lock) or __must_hold_shared(&ip6_fl_loc=
k)
> >> net/ipv6/ip6_flowlabel.c:467:1-20: mem_check() asserts &ip6_fl_lock is=
 held but lacks __must_hold(&ip6_fl_lock) or __must_hold_shared(&ip6_fl_loc=
k)
>
> vim +213 net/ipv6/ip6_flowlabel.c
>
>    207
>    208  static struct ip6_flowlabel *fl_intern(struct net *net,
>    209                                         struct ip6_flowlabel *fl, =
__be32 label)
>    210  {
>    211          struct ip6_flowlabel *lfl;
>    212
>  > 213          lockdep_assert_held(&ip6_fl_lock);
>    214
>    215          fl->label =3D label & IPV6_FLOWLABEL_MASK;
>    216
>    217          if (label =3D=3D 0) {
>    218                  for (;;) {
>    219                          fl->label =3D htonl(get_random_u32())&IPV=
6_FLOWLABEL_MASK;
>    220                          if (fl->label) {
>    221                                  lfl =3D __fl_lookup(net, fl->labe=
l);
>    222                                  if (!lfl)
>    223                                          break;
>    224                          }
>    225                  }
>    226          } else {
>    227                  /*
>    228                   * we dropper the ip6_fl_lock, so this entry coul=
d reappear
>    229                   * and we need to recheck with it.
>    230                   *
>    231                   * OTOH no need to search the active socket first=
, like it is
>    232                   * done in ipv6_flowlabel_opt - sock is locked, s=
o new entry
>    233                   * with the same label can only appear on another=
 sock
>    234                   */
>    235                  lfl =3D __fl_lookup(net, fl->label);
>    236                  if (lfl) {
>    237                          atomic_inc(&lfl->users);
>    238                          return lfl;
>    239                  }
>    240          }
>    241
>    242          fl->lastuse =3D jiffies;
>    243          fl->next =3D fl_ht[FL_HASH(fl->label)];
>    244          rcu_assign_pointer(fl_ht[FL_HASH(fl->label)], fl);
>    245          fl_size++;
>    246          return NULL;
>    247  }
>    248
>
> --
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki

Apparently this was reported now, 8 months after the commit is merged,
because 88e55a447038 (coccinelle: locks: Add must_hold.cocci) was just
merged in the v7.5-rc1 window.

It's a simple two line annotation. I'll send a patch to net-next when it op=
ens.
