Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797627504;
	b=poVFKuZRiy5oy59CcZP7wOL9wOuTfUSeDOKek04l2886myk5Lf1X+GqvUlQ2UgKLP/YB
	 PjmsEONhyT/pmrgESa5Q2HQFg+bgAiSMlknE31XWlpFPC8foDURSler44bhkV2OIhgLWM
	 FnGMhynY/bUUhqlbzFbdhue9/BO0xImtN17lJLBxn3pvTeenfIJE7dhtSlTcvq61kLPpQ
	 mfCfdLiSQX08fr40kZEZg3YpZ/gipFFYlYm+f/6mn28MzkcLtFfobqiwZ6EavkJkgCRlZ
	 0QxNh5fNXUBYJGsVBFnIk8XiRjLn7Ie0UbcUW+wVITrcTgTdsahfkQU6i2aMtDvAXpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=wMndGSzS80PlGhnWHCE226IU76L+0nCQP/SVqSKhPT4=;
	b=udL8som2Ungi13Hwc53IUWH03zRyTBCEZp+mr36wltEmpMSvv1qRGHh3oMhyhbL2zIkx
	 ZU2IKpROYjUd4G69wXejdSzeDwm3yn3qcDr/xiMAVOV81e9vOFvUx/02YsjfblvZFO+Dq
	 Ppp7QPc0eThvxuaTlGxRNwk4pctsQCJAYlspvhAy9gvS0FArptBA7kyykOiFai/CDamLm
	 sqqkoE9E/8e3gkKMaoFRjXQZeKC2rP0lm2IWohIobddMbkUNFCtvBgy6Ea32KcZI5+Jfr
	 uv+FMg+yXgVF/boUmH54Wv4TbQ6gx0RBsT1QzR50j6hppx4cwzhZsZ933+T/IevvDSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUhPBSIs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6425606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6425606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUhPBSIs
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4e2ec4b42so15231897b3.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:58:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797627503; cv=none;
        d=google.com; s=arc-20260327;
        b=EzDEKB9bNF+2W+s659TQVct+LbrZVDiHJ3XdLbf+gXxm/04pC8Ff2mSdUXlTTd7t+z
         B/D6PMgBfac5tXprXb2+p3Hg9Dkbs+HdBloYbKI2PWg0ynpYtgz2hmvEsV0luM/ofYMo
         r4hH7+ORaVIxnCA8RZjDTnjHQQreUdmplgyIKQ4dYOmMpbQ5++F3dPupZZupt2Vel4wD
         MLavnuyqUNEJS0RGDjUJV8aZ7uC//cshfxfPHLDNSxDbw1TkpGnxEwI0XDXepA7BafFW
         /WNrwNTwWDHJPylAWjsLxLXX1bxjV8mdKEHuxj2SAhdwiZ+luney0SsezZ+rrLBSzJTn
         Sd8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wMndGSzS80PlGhnWHCE226IU76L+0nCQP/SVqSKhPT4=;
        fh=tEOCmo8N41/aLUX1Puo9PXILnqXd6WvrcVHV3MAp8ec=;
        b=KLrWW2M1PUGiWSOnlIoVoBP9JBU7FCoS9COsfqjqX4mF8LO4GWe5HHd8LMXyI+ByRy
         nCzqWKWsvt08KnuVyfuEmVGWHGOrbk0N6HrVWmYAfXpYxWc1XppLhXQB5hocHH2PwvCC
         6nsxnWNUMH090P3GMkEL9csBf6a6R+Glaqd0/GcoC23vcrMEGJcyNN/sT7D16gvIkj7a
         29OMtqoAJ2VGs477+N8JiZ1GDZZb7T9BDhXrSz4Dw9rlmx1SIvI1BtceqKbx4jS6rHdN
         6Z+ta/z6khbhMknsXy1bX1auVR2K0Gwtw+sKO5w6MKkTEGI6OSiSF4uOOoJketzAK2qT
         vVjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797627503; x=1798232303; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wMndGSzS80PlGhnWHCE226IU76L+0nCQP/SVqSKhPT4=;
        b=CUhPBSIsNbWX+t6AxmOtIZmEVvwUdsoJpxA1muudfHLORjLERu8wB+X2GTGtWfxiZ3
         1x+4MHE6Rg+i7e+f94l3mkcdgB5vZnrfK8hwgxFta4onFdJNcwP0ucbVYDf5FmL6iDM5
         XBl78jsGx2xJ21geAuctZxOX6Lgs0zXLBOCs2Ho/2wtqhuhxxn6EEjsQBHzOvhXD5RKQ
         Lk2mbnOyRLoyEmeBUSdrlXJeX9i1C/oqIG2BfZKzr12jdNyh9e2UrB5NAkfoeRs/kxqn
         tL4elytuElufjQnuYXjysH2k08P3qz6Fwba4qH7YzicpjBsSjBNAxO8hR4LsPbTMUwNu
         ueiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797627503; x=1798232303;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wMndGSzS80PlGhnWHCE226IU76L+0nCQP/SVqSKhPT4=;
        b=vfZSDB0jRQaEjs3fp+qgBuuZhjrbIU7DYNz9wAaV8mA3dmduCVASJYPStiupkx0TUx
         U/Zfsmmi/CkY0GVKk5tUiT1VaeX1ukw1u+HmQNKAL+ZvKjN/nvdMqK6TBqgJz3q1q+wV
         39BDLs7f0dsDc0hDLxlRQfTZIxSCagGqSq0qAewed9mTRKBdrZ28QhTcqsTeqP15+9ZD
         IZV7kcizt/O9X2w/oMmPF5//akdOtf/SZ+Y+Xbai+oIcbSRBbx8ImwQ2hO1jKEaA/hg5
         zti6SH9d+2oNp6e8AshCpAk/agYhM+V63IOW/f5I37YaMe/QUiZPDNcjTZGZXrrZ3xoo
         8FJw==
X-Gm-Message-State: AB4q+uERO4/tVoaEDV+rOywoG+jX7ajOotJN3y4/z2wBuAgIag+ewl/H
	MytcFPNvahaeVtClvcRvmuJYv0t4HxcEltN4sEh63U1LiEyM/UhsdND/lEjSV3KkqhNN/DnyaNi
	pL676FzNAGenqGMqCAD4GdbvFg6vf6kXKME0nrmQ=
X-Gm-Gg: AZFdTZe9W1vNWEPadZz/huv5qSH3nNI/hgjEmux3IX/tFlRAvRBmkFOwgWyCFcAzDBM
	MIhxfJpIGon4vTRMvwvcToe1KKlataE5ZejZGPDA1OQozSXs0dyzK26wiBFJwqM/ED6z3wMvuyP
	LQjdj3lxc4MpCENjSqITUhGo+K0Pqqp6Y0c4Is/UmO0CZxTZwhbSXU/zz3iT5q+4ly76aDZF3IY
	0FjDZakoFXSoKBlYVAJHH49QsNNjy46m04IcM+n7eb3YKJFyY8crMKsTyJHZOT0JvHPLfVsF/GW
	zFwu/SG7q5IUPIdqEcnAuZ47w+QM1XhRYwt5ezx+THKVO9QGvoeLwFKd6XFHiAE/IKA2oUdSgJz
	MXZTmpssLEZNcuiYWGNuk0uy3wr+FGR0ZCpfSKGkzeulvAZ50b9Qb2WqvNSBwJuhFuHvDbexxF2
	ecTQeULTt2PdTMkzOQDX9Ko55tesnlLTR8g19/sbh1mmIiaSUu5hfRfXcrVRhlFLLuuZyunXEfw
	+h4GA==
X-Received: by 2002:a05:690e:1189:b0:67e:5b4:bc41 with SMTP id
 956f58d0204a3-680bd5d8f32mr3071889d50.63.1797627502758; Fri, 18 Dec 2026
 12:58:22 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218180609.52-1-deepspace185@gmail.com> <20261218180609.52-2-deepspace185@gmail.com>
In-Reply-To: <20261218180609.52-2-deepspace185@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 18 Dec 2026 15:58:10 -0500
X-Gm-Features: Aa3M54pZIMaa37ZIyka0JXaoD0sS249qP51d1wG682CSPEJH18MSYfG0-dE61q4
Message-ID: <CABBYNZ+fB9Mc+yOu7PQK0DRzRLuazf5n-CFAzihcqy5N6H7_xA@mail.gmail.com>
Subject: Re: [RFC net-next 1/7] net: skbuff: bound typed reads and pulls to
 the linear head
To: Jishnav Somisetty <deepspace185@gmail.com>
Cc: netdev@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Harald Welte <laforge@gnumonks.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, linux-bluetooth@vger.kernel.org, 
	osmocom-net-gprs@lists.osmocom.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Fri, Dec 18, 2026 at 1:08=E2=80=AFPM Jishnav Somisetty
<deepspace185@gmail.com> wrote:
>
> The total length of an skb includes fragments. A direct pointer at
> skb->data can only cover bytes in the linear head. Check that length
> before calling __skb_pull(), so a failed request leaves the skb alone.
> Check the full size_t rather than truncating it to the width used to
> advance the data pointer.
>
> Add skb_peek_data_as() and skb_pull_data_as() for fixed-size objects.
> Both use the requested type for the size and the read-only result.
> The former reuses skb_pointer_if_linear(), taking a size_t length to
> avoid narrowing sizeof(). Neither operation implicitly copies data
> or makes fragments linear.
>
> Exercise both operations in net_core KUnit tests. Split an Ethernet
> header at every byte boundary while keeping the same total length.
> Check the data pointer, tail and fragment accounting. Also exercise
> offsets, exact fits, zero length, oversized requests and result types.
>
> OpenAI Codex (GPT-6) drafted this patch and commit message as part
> of a request to implement and test a cross-subsystem hardening change.
>
> Link: https://github.com/KSPP/linux/issues/140
> Signed-off-by: Jishnav Somisetty <deepspace185@gmail.com>
> ---
>  include/linux/skbuff.h | 35 +++++++++++++++-
>  net/core/net_test.c    | 94 ++++++++++++++++++++++++++++++++++++++++++
>  net/core/skbuff.c      | 12 +++---
>  3 files changed, 132 insertions(+), 9 deletions(-)
>
> diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> index c609cafc7..76acaad53 100644
> --- a/include/linux/skbuff.h
> +++ b/include/linux/skbuff.h
> @@ -4380,16 +4380,47 @@ skb_header_pointer_careful(const struct sk_buff *=
skb, int offset,
>  }
>
>  static inline void * __must_check
> -skb_pointer_if_linear(const struct sk_buff *skb, int offset, int len)
> +skb_pointer_if_linear(const struct sk_buff *skb, int offset, size_t len)
>  {
>         unsigned int uoffset =3D (unsigned int)offset;
>
>         if (likely(uoffset <=3D skb_headlen(skb) &&
> -                  (unsigned int)len <=3D skb_headlen(skb) - uoffset))
> +                  len <=3D skb_headlen(skb) - uoffset))
>                 return skb->data + offset;
>         return NULL;
>  }
>
> +/**
> + * skb_peek_data_as - read a fixed-size object at the start of an skb
> + * @skb: buffer to inspect
> + * @type: type of the object, e.g. struct ethhdr
> + *
> + * Return: A read-only pointer to the object if it is entirely in the li=
near
> + * head, or %NULL. The skb is not modified. Use skb_header_pointer() if =
a
> + * copy from fragments is acceptable.
> + *
> + * The caller is responsible for alignment and for checking any variable
> + * length data following the object. Reload the pointer after operations
> + * that can move the data.
> + */
> +#define skb_peek_data_as(skb, type) \
> +       ((const type *)skb_pointer_if_linear((skb), 0, sizeof(type)))
> +
> +/**
> + * skb_pull_data_as - consume a fixed-size object at the start of an skb
> + * @skb: buffer to consume from
> + * @type: type of the object, e.g. struct ethhdr
> + *
> + * As for skb_peek_data_as(), the entire object must be in the linear he=
ad.
> + * The same alignment and variable length constraints apply.
> + *
> + * Return: A read-only pointer to the original object, now in the headro=
om,
> + * or %NULL without changing the skb. A subsequent push can overwrite th=
e
> + * object.
> + */
> +#define skb_pull_data_as(skb, type) \
> +       ((const type *)skb_pull_data((skb), sizeof(type)))

Why not just skb_pull_obj?

>  /**
>   *     skb_needs_linearize - check if we need to linearize a given skb
>   *                           depending on the given device features.
> diff --git a/net/core/net_test.c b/net/core/net_test.c
> index 80b41a2b6..0108168b7 100644
> --- a/net/core/net_test.c
> +++ b/net/core/net_test.c
> @@ -4,6 +4,7 @@
>
>  /* GSO */
>
> +#include <linux/if_ether.h>
>  #include <linux/skbuff.h>
>  #include <net/gso.h>
>
> @@ -1928,7 +1929,100 @@ static void alloc_skb_with_frags_test_tail(struct=
 kunit *test)
>         kfree_skb(skb);
>  }
>
> +static void skb_data_as_test_linear(struct kunit *test)
> +{
> +       const struct ethhdr *peek, *pull;
> +       struct sk_buff *skb;
> +       u8 *data;
> +
> +       static_assert(__same_type(skb_peek_data_as(skb, struct ethhdr),
> +                                 const struct ethhdr *));
> +       static_assert(__same_type(skb_pull_data_as(skb, struct ethhdr),
> +                                 const struct ethhdr *));
> +
> +       skb =3D alloc_skb(ETH_HLEN + 1, GFP_KERNEL);
> +       KUNIT_ASSERT_NOT_NULL(test, skb);
> +       skb_reserve(skb, 1);
> +       data =3D skb_put_zero(skb, ETH_HLEN - 1);
> +
> +       KUNIT_EXPECT_PTR_EQ(test, skb_peek_data_as(skb, struct ethhdr), N=
ULL);
> +       KUNIT_EXPECT_PTR_EQ(test, skb_pull_data_as(skb, struct ethhdr), N=
ULL);
> +       KUNIT_EXPECT_PTR_EQ(test, skb_pull_data(skb, 0), data);
> +       KUNIT_EXPECT_PTR_EQ(test, skb_pull_data(skb, SIZE_MAX), NULL);
> +       if (sizeof(size_t) > sizeof(unsigned int)) {
> +               size_t len =3D (size_t)UINT_MAX + 1;
> +
> +               KUNIT_EXPECT_PTR_EQ(test, skb_pointer_if_linear(skb, 0, l=
en), NULL);
> +               KUNIT_EXPECT_PTR_EQ(test, skb_pull_data(skb, len), NULL);
> +       }
> +       KUNIT_EXPECT_PTR_EQ(test, skb->data, data);
> +       KUNIT_EXPECT_EQ(test, skb->len, ETH_HLEN - 1);
> +
> +       skb_put_u8(skb, 0);
> +       KUNIT_EXPECT_PTR_EQ(test, skb_pointer_if_linear(skb, 1, ETH_HLEN =
- 1),
> +                           data + 1);
> +       KUNIT_EXPECT_PTR_EQ(test, skb_pointer_if_linear(skb, 1, ETH_HLEN)=
, NULL);
> +
> +       peek =3D skb_peek_data_as(skb, struct ethhdr);
> +       KUNIT_EXPECT_PTR_EQ(test, peek, (const struct ethhdr *)data);
> +       KUNIT_EXPECT_PTR_EQ(test, skb->data, data);
> +       KUNIT_EXPECT_EQ(test, skb->len, ETH_HLEN);
> +       pull =3D skb_pull_data_as(skb, struct ethhdr);
> +       KUNIT_EXPECT_PTR_EQ(test, pull, peek);
> +       KUNIT_EXPECT_PTR_EQ(test, skb->data, data + ETH_HLEN);
> +       KUNIT_EXPECT_EQ(test, skb->len, 0);
> +       KUNIT_EXPECT_PTR_EQ(test, skb_pull_data_as(skb, u8), NULL);
> +
> +       kfree_skb(skb);
> +}
> +
> +static void skb_data_as_test_frags(struct kunit *test)
> +{
> +       unsigned int i;
> +
> +       /* The total length always covers an Ethernet header plus one byt=
e.
> +        * Only the last split puts the complete header in the linear hea=
d.
> +        */
> +       for (i =3D 0; i <=3D ETH_HLEN; i++) {
> +               unsigned int pulled =3D i =3D=3D ETH_HLEN ? ETH_HLEN : 0;
> +               unsigned int frag_len =3D ETH_HLEN + 1 - i;
> +               const struct ethhdr *expected;
> +               struct sk_buff *skb;
> +               struct page *page;
> +               u8 *data, *tail;
> +
> +               skb =3D alloc_skb(ETH_HLEN, GFP_KERNEL);
> +               KUNIT_ASSERT_NOT_NULL(test, skb);
> +               page =3D alloc_page(GFP_KERNEL | __GFP_ZERO);
> +               if (!page) {
> +                       kfree_skb(skb);
> +                       KUNIT_FAIL(test, "Failed to allocate fragment");
> +                       return;
> +               }
> +
> +               data =3D skb_put_zero(skb, i);
> +               tail =3D skb_tail_pointer(skb);
> +               skb_add_rx_frag(skb, 0, page, 0, frag_len, PAGE_SIZE);
> +               expected =3D pulled ? (const struct ethhdr *)data : NULL;
> +
> +               KUNIT_EXPECT_PTR_EQ(test, skb_peek_data_as(skb, struct et=
hhdr),
> +                                   expected);
> +               KUNIT_EXPECT_PTR_EQ(test, skb->data, data);
> +               KUNIT_EXPECT_EQ(test, skb->len, ETH_HLEN + 1);
> +               KUNIT_EXPECT_PTR_EQ(test, skb_pull_data_as(skb, struct et=
hhdr),
> +                                   expected);
> +               KUNIT_EXPECT_PTR_EQ(test, skb->data, data + pulled);
> +               KUNIT_EXPECT_EQ(test, skb->len, ETH_HLEN + 1 - pulled);
> +               KUNIT_EXPECT_EQ(test, skb->data_len, frag_len);
> +               KUNIT_EXPECT_PTR_EQ(test, skb_tail_pointer(skb), tail);
> +               KUNIT_EXPECT_EQ(test, skb_shinfo(skb)->nr_frags, 1);
> +               kfree_skb(skb);
> +       }
> +}
> +
>  static struct kunit_case net_test_cases[] =3D {
> +       KUNIT_CASE(skb_data_as_test_linear),
> +       KUNIT_CASE(skb_data_as_test_frags),
>         KUNIT_CASE(alloc_skb_with_frags_test_tail),
>         KUNIT_CASE_PARAM(gso_test_func, gso_test_gen_params),
>         KUNIT_CASE_PARAM(ip_tunnel_flags_test_run,
> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 074058636..dddbdfdef 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -2790,20 +2790,18 @@ EXPORT_SYMBOL(skb_pull);
>   *     @skb: buffer to use
>   *     @len: amount of data to remove
>   *
> - *     This function removes data from the start of a buffer, returning
> - *     the memory to the headroom. A pointer to the original data in the=
 buffer
> - *     is returned after checking if there is enough data to pull. Once =
the
> - *     data has been pulled future pushes will overwrite the old data.
> + *     Return: A pointer to the original data, or %NULL without changing
> + *     the buffer if @len exceeds the linear head length. The data is
> + *     returned to the headroom and may be overwritten by future pushes.
>   */
>  void *skb_pull_data(struct sk_buff *skb, size_t len)
>  {
>         void *data =3D skb->data;
>
> -       if (skb->len < len)
> +       if (unlikely(len > skb_headlen(skb)))
>                 return NULL;
>
> -       skb_pull(skb, len);
> -
> +       __skb_pull(skb, len);
>         return data;
>  }
>  EXPORT_SYMBOL(skb_pull_data);
> --
> 2.43.0
>


--=20
Luiz Augusto von Dentz
