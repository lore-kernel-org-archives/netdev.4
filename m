Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470001;
	b=Ds3gASMllPrJDXeQ0v/ZoUP240XLBukNRV+Hak6jcyvTL0aDR1CerPG8bZTxmF/WIdmO
	 4VXIL3YASUgCaYZJX+UilesT2MhftSnzxdyBMlQRSHJu8ipDeh4Rk6hrZ8aL22BUZaI6g
	 K6CpVG8/lDM3rZEi+bLAZbnX6+S8BlNDNjXSPA2r1lI2kfv70GHqt+AcL5kG80ab0O8s6
	 zhrYzkCeqX+Fdu63B36PnnIqzu9PTewfPNp4kH+pDMqPq7f9aQUSnX5a1DWbT7EXWaucq
	 XrE7KrMUKKFt1SFW9QWcWbWBIpjbPpwhuffwyWl6xoKd9HFCsKNLKCv8vvavWYegx3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wKRBfceJFnA0yBIc578D/QepQHC8jPVZSgpPvNRyCF0=;
	b=PKEc52m15HT2EiN8IaEu6t2gJBc/ue8zDxlA7VJNYsncHlK0LS4cqPp5Sgclz5d/t1Qa
	 +6Ia1BBhAGBqm6+xdDQkDR0YiepiC6pfBGv7P2jkYhjezdOwUrLEi5jI7tgjIxhMifK01
	 wUyuy+UXMdtnEp64UO/f42OLqc96+f+yvZymhCm2aTDtQg+AcuohS+dtVLdupuZrT+byH
	 SQbNG+cfur7KiEOT9mmV2qbEFlbQpA3Oc8eC88CENP2KZvR/uI9nXS2XKQRZ8B/0gk5sA
	 AcD7ehrkNjGrnNFHy/ZPT0c2tMt2mM9jhkC3nI7XF64NmK1XF8RbYfK2MpfPGjoNndA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qL5K5nBL;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C1E606A320
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C1E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qL5K5nBL
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f1713db53aso363635ad.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797470000; x=1798074800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wKRBfceJFnA0yBIc578D/QepQHC8jPVZSgpPvNRyCF0=;
        b=qL5K5nBLimn8EryY7cr257fL+jvenmti6FdzWwJ/zDbeCQWcN8uMQLJNvXmcgLSB+B
         BMNfJfYPs/SGTjaO8N8weWgS23jqSO1XJH4oWJyhh/FBHxB38gXFT2tvpyUOjniKxgLr
         IyoEg9Gif6RVfA0tyQ+AUDHu0Zxm/dazbsyWGon7rRoOuldn3pepNmzA0+lKVOiep6Y2
         +Gqm70i9fBlLG7N7fio9UoYeRhtxWE3vbAaMYC77X4Hgn1UidHfXeWv5ji188VBogfa5
         N0VF+w39HRJh+U6wlyt6Ia7Azq0kY+MhPCtVCFMhHp2tihDgjI5ew87oti1bHt+e+yz7
         0NFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470000; x=1798074800;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wKRBfceJFnA0yBIc578D/QepQHC8jPVZSgpPvNRyCF0=;
        b=VRIJFl3wEGEBKLaftLDq2AdRRXRbkP+ali0b/a/xM4GOBR5CRuL4Gr8wjCII257UT7
         iaRt4NKDER4oxKPXwr5VpZ/fyoxJDAc1On9oW6qepXwyhx2V/I4nwSxz8dVnJJ2wBZaf
         Wb/+vv1G3cn8VfsW4554taMChbaKYuzLm3cMv+09EWVUAGIa/zPhuqjeJe0k781gme5m
         GicRgll6U0zzH8brUy0UR8q98ucGGdxuOLpmYFrxOKAumxaYs10mA+jwC6Y/NkQgi2dx
         8kqWurg7iaLxJEG/y64sPPkH00sWK//tjS7q5LRKnT4m43Q30YZYrNYtIi51Qwftinio
         mgPw==
X-Gm-Message-State: AB4q+uEBXu83mQVfXOWwQnB7QvZdUvQX7Gc4Iy87zLn/CZoDhsqM+s2O
	T5hd7PsqXwXEhY9Sa9goOTXHWTkZgMAY7vJAc9EtAemL9QZ24HqBkBaH
X-Gm-Gg: AZFdTZe42vwX/mphb3TCD+zLqSYylPkjhdKPbUkax2R2pjIq9fBq0lfS7MX0lOne6/X
	cVPR+8+32TXI2hz3YPKU6vwAB2vGF60lzi+r6eiALfAuw9zVQaPB+0yOZkO33uWpq32vAx7JWT9
	xuEFtg6s55fGwaM1n21qmxLIR9GcQTEJiwW5GGtkhtJ8xD5RVVVz+JK++i2JAVW1faRBXlys5PS
	rKQdXljjc68s9qBDqN/UOL8FbIUIuwqt2hJoGji7EJr5H3i4A6EsNBR+D8ue9O9oS/9LxwafMdK
	b1Rw9OarrfJxYrnKvKOTIkCwzdVtmDJsnGKl0UpP3dsDJWq9HoV5g+RcZ2jOjYoHdRDJi8Ysubs
	1Ldj/iu0zeZEizdj0jgmF+aPXoGIamKr7hi1mxN3lUB7j5Fz90soHAoU5ZokdPNdKTwyFku9b6J
	/omv6+M6qWONRbR3ZW+feFrsrLRBM5ZVeEl3sgRZTz3MMoUk7lwZ6DJkCaueItZeJg6bSCX2rT8
	rU7cqUG2pThZYvQi1ab15Ypj/TFuFMEKovF0rpEEcbkGES8W1U0e6yPrlZ4YdApS+prj9J7+gLy
	yLygPbJQh+hhybjubjKnQGQjEZZdsU2n6Nvuppn+IXGo0rmaF++EExiwsm2zCbbrjsCGWgkiJaQ
	aOaUhZxiK7E1Vjawk+WBlkMHXcJCRYcvGBfmLnd+oQxG9XeHASuqYzkQZMg==
X-Received: by 2002:a17:90b:3904:b0:3b9:576f:17e9 with SMTP id 98e67ed59e1d1-3b97002737bmr95698a91.6.1797469999979;
        Wed, 16 Dec 2026 17:13:19 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aefd74asm4096215a91.4.2026.12.16.17.13.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:13:19 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	Miika Komu <miika@iki.fi>,
	Kazunori Miyazawa <miyazawa@linux-ipv6.org>,
	Diego Beltrami <Diego.Beltrami@hiit.fi>
Subject: [PATCH ipsec] xfrm: refuse a transport state that does not match the packet family
Date: Thu, 17 Dec 2026 10:13:04 +0900
Message-ID: <20261217011304.102904-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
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

xfrm_bundle_create() keeps track of the address family the packet has
after each state of the bundle: a tunnel or BEET state changes it to the
family of the state. A transport mode state keeps the outer header of
the packet, so it can only be applied to a packet of its own family, but
nothing in the bundle code checks that.

validate_tmpl() refuses a template that does not change the family when
it follows one that did, but it only sees the templates passed in
through xfrm_user. Other policies can still produce such a bundle, for
example an IPv4 transport state behind a tunnel state that turned the
packet into IPv6. parse_ipsecrequest() gives every PF_KEY template that
is not a tunnel the family of the policy. xfrm_policy_migrate() can move
a tunnel template to the other family without looking at the templates
that follow it. And xfrm_tmpl_resolve() resolves a sub policy and the
main policy for the same flow each on its own, so both can be valid
while the bundle they make together is not.

The IPv4 transport and AH output code then parse the IPv6 header as an
IPv4 header, and ah_output() copies the IPv4 options with a length
derived from the IPv6 traffic class.

Refuse such a state in xfrm_bundle_create(), which sees the final bundle
whichever way it was built, with the -EAFNOSUPPORT the function already
returns when a state has no inner mode for the packet's family.

The problem was found, and this change and its tests were prepared, with
the help of an AI coding assistant (Claude). I triggered it on
unmodified x86_64 kernels in QEMU, through each of the three cases
above, with a reproducer that I can share privately. With this patch
sendmsg() fails with EAFNOSUPPORT in all three cases instead.

I also ran the net/xfrm_policy.sh and net/ipsec selftests, which give
the same results with and without the patch, and checked that a nested
IPv4 bundle of an ESP tunnel state and an AH transport state still
passes traffic. I could not get a valid nested bundle with a family
change (for example an IPv6 AH transport state behind an IPv4-in-IPv6
ESP tunnel) to pass traffic even without the patch, so that case is not
tested.

Fixes: 76b3f055f389 ("[IPSEC]: Add encapsulation family.")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
 net/xfrm/xfrm_policy.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/net/xfrm/xfrm_policy.c b/net/xfrm/xfrm_policy.c
index d2e938d4d..de7c05109 100644
--- a/net/xfrm/xfrm_policy.c
+++ b/net/xfrm/xfrm_policy.c
@@ -2720,6 +2720,16 @@ static struct dst_entry *xfrm_bundle_create(struct xfrm_policy *policy,
 		} else
 			inner_mode = &xfrm[i]->inner_mode;
 
+		/* A state that does not add an outer header can only be
+		 * applied to a packet of its own family.
+		 */
+		if (!(xfrm[i]->outer_mode.flags & XFRM_MODE_FLAG_TUNNEL) &&
+		    xfrm[i]->props.family != family) {
+			err = -EAFNOSUPPORT;
+			dst_release(dst);
+			goto put_states;
+		}
+
 		xdst->route = dst;
 		dst_copy_metrics(dst1, dst);
 
-- 
2.47.3

