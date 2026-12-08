Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747751;
	b=CTfzWdOx5mF5Gj7cuj30PbgKk3bVnMOLCGmZ3v9I5FqSzAFk04cW8QAXyUpAUVeHdtzD
	 s2SqiCo3/fFU4PKPpC+fCLOJSwLMVeHCABNGk7Lc7wCJV8fYVdYnEd+NMPbYjjE38yfs2
	 VudjsBR/kFD/CEag2HjtbRI+Jq5QKSpjFOtwzq5vYmEm1YM7hTvIX0+LW3hFxpD1welIl
	 KhFW3dOVgc6/1SUnwmuvT2ChE/6kAw7yoJU2bGgTTOA9LHOMwbeZ7rzgB+uMgbQdD+VHu
	 IdBCXNwRsn0/ojaMY5bMi+VsuBc9vezt1hkVyAopaPUt4PvaKFGLGe3ZdqO2EMlLfeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ren1vif+8lIwpFr5NHAXE/qVH3VchWJxf/Ioxs0GDpg=;
	b=BqdR35ujoVu8vPHCRsWJe3W+MBXASFRqiAraVArnZTHzzBkEFkTpfpfe/3JsoAacnGhc
	 7MNqZmunAJQEDHyOK8li6dmoWnJBJfVqtrTuL1WHkxTibwewSQRHlMT1ABUze9rhOkrne
	 c57+xbP7EeLv3e15i3p+q4WIj5649OKYn7UxSvCtKpADdHPHVok27jNu8pmxuOaHooz6f
	 TJf3zJ6OMEiFrG0nFOMMwUP//ipvc1WHoFA5Za0UmmeYRMghUHesxKyqGihUpz5uSDPFz
	 7R9ngTGP0mJU3IGGxnowpRSRs0d17spvIYeVMMnC9xshnumeAUzRrTGLl9QQ5n9yqsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SFyJWYsQ;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C686606A68A
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 16:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C686606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SFyJWYsQ
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso866453a91.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 08:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796747750; x=1797352550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ren1vif+8lIwpFr5NHAXE/qVH3VchWJxf/Ioxs0GDpg=;
        b=SFyJWYsQ6Gsp92FFdwWz4ybHICUYuKjdd1YbRNGRo/TzdTO+5rEF7bS1bKscL2GSYr
         qNoYhi1jwA41rVq/ywkjZnRbCSmfg1xFrf/tO34ZmH+G4l75RQKVOX71/hk4WM6QqUtG
         qWWrfl7TFHk2D8f4TTzkbghW6JBEVxZG4rik3Z995VDFHnqbpOJMhGf1OF5G6VxKOti9
         iz346lpTPa7F67mh9FrnLfAKg8F+B7HKdfBZMfp1KGgpVS02eQMlyuEPL4yYy7I1E8qz
         qrZrXz92/9sBO/NBl+lTYNzVFeaAbS+80WAk+rjgGiidIKG7nzbAFy/a5q8T2Bd4PTfh
         /+1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747750; x=1797352550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ren1vif+8lIwpFr5NHAXE/qVH3VchWJxf/Ioxs0GDpg=;
        b=MDRRFkMx3TcbsXgrVksnJj+U/cjvEvThdkrt4y5qOGtk+k/ehIOq4EDq/WyLfAaJ7w
         C5FFesGVdXeNTbvfIw1N6dEuH1D628S5VLIVaz2gIzZJGts3EzGb6ltW7uUfmfg1YESj
         EZ58E4x1lk+opz5/qD6QZbl6p8iHAYVwQVczx6e78YlRWRbOsmWTdpjcO33RjnVjHft2
         QQM7aKzwPfkpu1td+7TJhOUM94O3YWGIliaXsbp858em+JrcPMMW/df/AFdnY6iIuz+U
         gjW+9+mW+GrMqkwD2zgv9+5+pgKAoMSSH0YRINX1pID9NcXVcLoRvnJWzuAbZfsgJ1Rg
         QRLw==
X-Gm-Message-State: AB4q+uEqsATbyTlbiwqXoNrQFZhd0b3eSCWHJavPymW43B7diZCqPJ4X
	I/gk8eU3spyN3UA+j9n4jpxBkM5ISkJCss7w0ELECI7Tb8infSUBqsM62mHc8D8sR4Wt/G2siC+
	DAirri1+iVA==
X-Gm-Gg: AZFdTZeDYXNoceB9zSN3CS4kl7RHr4SygXXDJ0RKbVEBKqwJJJhozoOqakbL+EQvjXi
	Wr6WXn7CiDdSUA7eXxKFhiRMjya2H+GU7Cj7dPvuH1GFv8U5C20cHMUPUqDz80Kq0VYl0OkBd16
	OE11SPk6X4/4Ri7+ccajwl57kIsb0VoXyg9sNP0vXoSEF5OU1/4RsyS588blBoskG1EYEgDjzax
	c7IWGQZ9Qe8NoWU/ipkLuiJ5W28ETxdy8aUjJM4cp+/wkXzKq+Iejilq3IxR0apHaS0W1Z6UORt
	f9gBgE4YeN6SpmL+R5GCre+V+jwLA1CHO3sRjr9y4gmGElyBujNa5UImbP8glPHWVuWYQSoT79o
	w54GYO6RU7lxBx5gM+fYwvBmGh989Y2bxQFpoTjkuR1hCGmSz8Lf3MKZ69+UsExRmoLOy16mnlJ
	Qw2dTEq9f03X+/ccJYmQUbA0zyguGKpvgTXq7XJiNUFQk/pODRKGtmt1XvwwlljL6WYA3f0unHz
	y3irBVcVUbaqXWwF7E7D8w+vxRJGcAVfvk9pMN0qxbzQRJPMOzeljuF69p8DoRZcvf49JeltdA7
	h4xPlXYhHbfSnDXxlDqJ6zv7ByGxSJDcxP2+aemuNLEcvoyJjeiz5kosPDFfvZujGFTVWo8XHX/
	Xc5xMtjgjmTdd8w==
X-Received: by 2002:a17:90a:dfcf:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3b86f1172d9mr99423a91.6.1796747750358;
        Tue, 08 Dec 2026 08:35:50 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bda8849sm5220660a91.8.2026.12.08.08.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:35:50 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 0/3] tc: remove the ipt ematch and the xtables dependency
Date: Tue,  8 Dec 2026 08:35:09 -0800
Message-ID: <20261208163548.25162-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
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

While working on iproute2 cleanup, AI discovered a pre-existing bug in ipt
ematch support. The ipt ematch aborts in free() on first use when linked
against libxtables 1.8.11 or later (which is present in current mainline
distributions). This means ipt ematch has been broken since 2024.

Rather than fix a feature nobody has noticed is broken, this series
removes it, which also lets tc drop libxtables entirely.

What happens
------------

	$ tc filter add dev lo parent ffff: protocol ip prio 1 \
	      basic match ipt\(-m limit\)
	free(): invalid size
	Aborted

em_ipt.c points both .orig_opts and .opts of its xtables_globals at
the same static array, and xtables_set_params() hands that struct to
libxtables as xt_params. xtables_merge_options() ends by calling
xtables_free_opts(), so the first option merge frees a static array.

This worked originally: xtables_free_opts() used to skip the free
when .opts and .orig_opts were equal. A fix for an ebtables memory
leak dropped that test and took em_ipt with it:

	commit 933e605154c439218f73f48b028abbeed336c3c5
	Author: Phil Sutter <phil@nwl.cc>
	Date:   Wed Jan 31 18:08:43 2024 +0100

	    xshared: Fix for memleak in option merging with ebtables

That is in iptables v1.8.11, released Nov 6 2024. iptables itself
only sets .orig_opts and leaves .opts NULL, so it was never affected.

Scope
-----

The crash needs match->x6_options != NULL, otherwise merge_options
returns early before the free. Of ten common matches surveyed, nine
abort (limit, conntrack, policy, mark, udp, state, comment, addrtype,
multiport). Only tcp survives the free, and it is then rejected for
lacking x6_parse. There is no usable invocation on a current
libxtables.

Why remove
----------

Fixing the free is a one-liner, but it would only expose the next
untested layer. 1.8.11 came out in November 2024 and the distros
carrying it shipped through 2025, so the ematch has been aborting on
every new install for about a year with no bug reports. That is a
fair signal there are no users left. 45dc1046 ("remove support for
iptables action") already set the precedent for retiring the iptables
integration.

Removing it has a payoff beyond deleting dead code: em_ipt was the
only real consumer of libxtables, so tc stops linking it and the
bundled include/xtables.h can go.

Patches
-------

1/3 removes the ematch: tc/em_ipt.c, its Makefile lines, the
    ematch_map entry, and the tc-ematch.8 section and example.
    TCF_EM_IPT stays in the uapi header, which is synced not edited.

2/3 drops em_ipset.c's #include <xtables.h>. It uses nothing from it;
    only the in-tree uapi headers ip_set.h and xt_set.h are needed.

3/3 retires the dependency: deletes include/xtables.h, removes
    check_xt() and TC_CONFIG_XT, and drops the now-dead IPT_LIB_DIR
    conditional. Kept separate because it is a user-visible build
    change: ./configure stops printing the IPT line.

    Note check_ipset() becomes unconditional. It was gated behind a
    TC_CONFIG_XT grep, but it only compiles against the in-tree uapi
    headers, so leaving that gate in place would have silently
    disabled em_ipset along with the xtables probe.

Testing
-------

Built with libxtables-dev 1.8.13 installed, so TC_CONFIG_XT:=y and
em_ipt.o was genuinely compiled before the removal. Verified the abort
first, then after the series: clean build with no warnings, ldd shows
no libxtables, ipt is rejected with Unknown ematch "ipt", ipset still
parses and reaches its runtime check, ./configure still reports IPSET
yes, and tc-ematch.8 renders with no groff warnings.

Stephen Hemminger (3):
  tc: remove the ipt ematch
  tc: drop the unused xtables.h include from em_ipset
  tc: retire the libxtables dependency

 configure               |  47 +---
 etc/iproute2/ematch_map |   1 -
 include/xtables.h       | 598 ----------------------------------------
 man/man8/tc-ematch.8    |  15 -
 tc/Makefile             |  18 +-
 tc/em_ipset.c           |   1 -
 tc/em_ipt.c             | 207 --------------
 7 files changed, 4 insertions(+), 883 deletions(-)
 delete mode 100644 include/xtables.h
 delete mode 100644 tc/em_ipt.c

-- 
2.53.0

