Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925100;
	b=V1ddzEFR6c0CflVz9BmGJdKuhgX1lIGDCn0RsxW8CtIgeTtJvOT5Gf7h+mOfBgpuSkpk
	 Yi2+xDFc97Aj5t0bWgQ/QY2hxemAbIf44FPlIcgxeyJNH5dYQlokRa5h0J2aQSPh8kTvu
	 kyXs3txacRLWFkjLEp20HV2qx9Ufea765c5KKC43YmzQhCWwnDmYmxAKQcy18ROz8k3M5
	 S5qVuwyRCqkeIuQwggNXnmQqaRc+V6HLmSOggMEtr/OTHd/mQZR/v4cZU1q6OIn4xqh29
	 oq8pcigEWiumo8/+iSEEU9SRDGt/amExxQVHIOsEuDN5wCK/gJQBTwvTwRGT7BDb33Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D/J2KZY5RA9u65OZseML6eCIc1WkkJVGzmUYbIxXSVE=;
	b=ICzkVwK9OWfCpvJ4I769AGcz+HUpEAeRlL2j52D+vV4fJv4L0kvk1xO3yeIO5/+vaAL2
	 +cemWIISwV1OK7tppwG8QurRWEHMX+h1RsSIThq1MxknGPwy5X7YWFhHZu2GsCwW4s3/b
	 e54To5noYaxtyOmvKMqmoqwiY1kC/dvre2rh9lqZzoi9aB4lkUoF6vBzQB0S1EpTK3h0E
	 TuGhOgcHr3Ffr+wr87sTcTKtUjE0PvHqIFVYmmKpMBd6Kk53ulOaucdu9aYXPOYkzA9K7
	 K8TUtf1gzk5KrrjC18rPBHANwx5BJuZijnPWeRTcatFczDLi/zpJD7ndCgl4j9ksdnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hCakoyNH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A505606A327
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A505606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hCakoyNH
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-57f85c27458so10786b6e.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:51:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925099; cv=none;
        d=google.com; s=arc-20260327;
        b=qkfsDOotyJqzQ9ivz+w/g2DADbfdoAJyopqcmXsYY+bKNANby3Og3gkfJvCnsX817C
         DxW2oe0QreDi6yTvciY29x8UEwYyVEvPXoAGG5y8nQFw8VTn6fxkPC2EvNO249n7LA8X
         HSmmbaeXMm1IdtwG2O2uo/7+LTmLOgjGjF5eCm0miqwoz/oaUEuXtqPKADh/rVAGwe7d
         d5sK8y/NDl+ua41b1luF/3Fn7SXRu9KFppu65R2ElXZNhG8dBreEabvwAb6TVo6SzU4O
         3dG+GOVDL7iXnq4we1v6DoajuFy0fMaAexz3bpeQ5Pgzuh1/m/3Zu1MXBXqWHSiDvrU0
         GI5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D/J2KZY5RA9u65OZseML6eCIc1WkkJVGzmUYbIxXSVE=;
        fh=Rd/X7QnpPWTOrVpmtIZA27pdu01K63JYdwsMhPR7+yI=;
        b=Wi7hBXrD9rO/E+NkYNOBx9AyCux7FOj9ioF/x513jfRgaldzdi0a64jsWZ6u7OPHl4
         B60lcvqG/aHbqVnh5tKu7bdv1wNwiNwKi+o/IeqqVu06OqDW1NDewea3cjB5bqlphV75
         OqJ2c8n5Y6mw2hyvVr2kyOrC+lPzMDx91lWBAwsWAAwpes0DW6Mgw5F6qcPgv/Thv/ST
         BjUsnMWAQfXPLbHTpmP9PuDwSkC9iXtzVsiM6r0Lx/lSwgOgPkaK1+3SqrV8aGwVEZBM
         Pj2XRO1LOYFyPQBitBBMsboUFqXa04L042tJzgObRTuSlDBGMuNopriM602jVw5rawq4
         nhVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796925099; x=1797529899; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D/J2KZY5RA9u65OZseML6eCIc1WkkJVGzmUYbIxXSVE=;
        b=hCakoyNHDXHxqxBtdxvM2fFrnqx5x7ma+Y4MAyRtsAxuPDXkaF6UA0NWJAka0GLOXQ
         B7gLOEMAcGu4U/DY5zI74R/AxBqOEtsActBZ6M03yvf6QPLaC81wm5l93UqBUo22GqhX
         IzusXmPXf3EV1GRYpoZ3eUp3EnCZe4IAkaE95FVsmgRbEv/bsc0zq8sARZ5bmYrieRlE
         jAaWwZkBsHY3wN8xBru0WKHYFVZJmXrlimcB3Oj0ARjryOHxgfle+EpllPkF0C5jbon7
         ydeyvBtpcno9Ve/7LN5wC6BN+i084RZBPV3J+EkefADBiV4ac/yNUPS/qen3Ykms/xdV
         MoBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925099; x=1797529899;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D/J2KZY5RA9u65OZseML6eCIc1WkkJVGzmUYbIxXSVE=;
        b=kfU7brVVd99PxJZI59S6NJQUSPKixS2zvUnoXaNJ3Sr2R7dJGTuG/jNuL3ybtRyBXn
         mGJ5u4RUMvnvNYqlzpqklkW14H/qDJLoBqzvT8TGyvGLBWaTYI3SKxrac/zE8XoHEatm
         B0fwXzFb0KGWldXvOqdCpEXrm4oWM3w5lJjqVFpgCzTabfUvWuDJUgfaEaO1tBHCK8f4
         Jui1gYyNrGRJPbSQACLUqhtMf0jSb75HkLEvy/lfRMOgHGabSXQtn8ZZzoKs4KHj0Iz9
         0dRo10xeeGHAu5NTDbGV1oa9fJTgLPn8TTl69XNA8Fx7MKh+dUalUutjPeYzDOIvL5hT
         GfwQ==
X-Forwarded-Encrypted: i=1; AL+hErEVtQ7d0TdnTf39gvwDfwBJdH1/2zWHtYQbxeWDcW8QYRbpjjB8YWWy5vyeyG8XbEbB0Vs39vM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LYbZOGv09N9DZFo72pwsn/vd14Agk6CLNuXLZY2AvSHtVPUqL
	Df9l+TNefVZsL3jxAxGMrT86+a5atSv7gS1rUOdg2h6qBLjULbcmDoiEYaj6FR6ap4W0Oy4PXhX
	l0V3PT9v+KMPSgQpKEcvbdEokcMa/jyQ=
X-Gm-Gg: AZFdTZfEFv8UaN2wqAILpD0Xu3fbFPb1YfJ3e3f3QximYFhrP67BvVLnSYqDvGcwx4Y
	W2e9wHm2zmjzD7BMhdQ0MuyGXoyQNsIl1o+3cOF0TK2PtgrcVvcLpucYcWbhcr9G6gRGQ57hfML
	YJXY0xXfv77+ftCqL0jaY5Jn20aaCqkXvVsubVKNtuWUe9MbXxdtpbt2173xfIsWsoS0aU7jHUW
	dWG12oUr22Tj8yIDKSX5Var9Z+xXWmpEpwLUXOvS7UzL8LUY6ZY+SI4BaczIczS9CcRc1ZU4awR
	pb2Y7Xa4NAZSPeRu+B55irT5iUPlUHSDKb0AhrOr4wccgO1ZXqR/MVOBw/H2YdTqkQtHV0/IsZH
	2kWcl5+CUNy5NncuLPCx+kyGhkNjIA9OYGNrDSVC1CI3YtgBEITFJ
X-Received: by 2002:a05:6808:13d2:b0:4ea:fd9:6979 with SMTP id
 5614622812f47-57fc60f2f5cmr19315b6e.3.1796925099154; Thu, 10 Dec 2026
 09:51:39 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796594604.git.chris@chrisdown.name>
In-Reply-To: <cover.1796594604.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Thu, 10 Dec 2026 17:51:27 +0000
X-Gm-Features: Aa3M54qN45U8M4rYnEvqatgOsQp0trh8-484oJ2DYsDJBrhQk0dnT_xMbxMJICA
Message-ID: <CAGSyskUR+=gPYDjQUj8bUM68_D6Wzd4p9x7yoVCo1R323LEJpw@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] netconsole: give the console of each target a
 unique name
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, pmladek@suse.com, 
	john.ogness@linutronix.de, printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 5:17=E2=80=AFPM Chris Down <chris@chrisdown.name> wr=
ote:
>
> 0d97bae9abbe ("netconsole: register one console per target") calls the
> console of a target netcons_<target name>, but only 15 characters of
> that fit and a target made through configfs always has index 0, so
> targets whose names start with the same seven characters all register
> a console with the same name and index. At the moment that only means
> that /proc/consoles can't tell them apart, but with the per-console
> loglevel series [0] applied on top, the second such target fails to get
> its directory in /sys/class/console, and the replay trigger planned for
> netconsole [1] would go by the same names.
>
> Patch 1 gives a new target the lowest index which no other target with
> the same console name has. Two such targets then become, say,
> netcons_target_0 and netcons_target_1, and a target with a short name
> like foo is still netcons_foo0.

This looks like a lot of machinery just to name the console of a target,
and I wonder if we need the target name in the console name at all.

There is already a mismatch between the two: a console name is capped
at 15 characters while a target name is not, so the console name can
only ever carry a truncated hint of the target.

What if console names were a fixed prefix plus an ID instead? A single
IDA shared by all netconsole targets, configfs and cmdline alike, would
give us netcons_0, netcons_1, and so on. They would be unique by
construction, with no need to walk the target lists or take extra locks
when a target is created.

The target name would then stay a configfs concept and not leak into
the console and printk side. If users need to map a target to its
console, we could expose the ID, or the full console name, as a
read-only attribute in the target directory.

Gustavo
