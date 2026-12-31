Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798753151;
	b=J2JLJ+4rBwvfNehU1z5llOTNblH4Fda+vw7ssOPIWkHxU2xajaTpqDA0Zw3UAgqAt6ds
	 yITWovlvcOjdWpwJSoSoRF0vx1849dyEx4/oMy7rczzV6mafi47QW2j77UGBK6LKs9hZ5
	 19UW2Cz2B2rVz9zZ4xmI9dWaKlab2gjZ2ffz0z3BHHOrYQcJQLCR5etdpXdC4sMOA/+nP
	 GuIjgtSbRaVmWIktzZMIX39zQ1POoyE0NOVy6pL95CgAO10MnI2zyo1Z/kL4Hf0zi5303
	 5dB5NWBugLPRceLgLVCnsxpGkoLMC3UwcdsayOYRYNjdJezdw0LxYEBPbem76RJD+eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=e2Itbt/XSpHVchEBHpwfpkUKwgfLDM7QuGDjdC23f/Y=;
	b=l6zjqidZ71+Z+48oU7bEJneMLHnYX0+QHT7kkrKG02U+V6dRrCFNgqOEP2FX++Xo8c3i
	 b4Px2GIuaGjTGZ5Fe1l9fguzX0kOWO5vPAsmzxrPej/lDB3UtvSA6UxlR/0oF73XL2y0H
	 zFZkCmdUGgwpP3/aSPWlJ8Pb6glH9X6pCAJeCeopTtOdEbj/dCNcog/cVnBgf2IT9R+7v
	 2BtM0f8kwXrsuOJDXryKMhCTsGbrzXpdjK12TZeAQ90jYiqF3UkyZRUt0SsU0HhD2qSpU
	 zviYAg17b9CZuKWhfuaBV8MPvHo1tw8PDE0cNG2A3pw320vCQ1BVXFl8c0ZCGU4jMmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a6oAGiON;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BFEC606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 21:39:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BFEC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a6oAGiON
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9248b332c86so81591256d6.2
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 13:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798753150; x=1799357950; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=e2Itbt/XSpHVchEBHpwfpkUKwgfLDM7QuGDjdC23f/Y=;
        b=a6oAGiONdlJGyDtdMhbjIa+GhxTRySF3Y6EV+RjADVRK7HmvCxTABx9eyof83YApDs
         52pW13ZnhOPUkpNtYIZ4DpYvreAxrGqEM3N0/1or6uY6ajJXN2myCpmpZej4QxksMPyI
         zVVJBlEuUhRu069F1rDneNJ/S93rgo4NjAdIr8K+ZG+bFeG2OnWvbPVifSDYRd1bYr7Z
         pw+PEmofUGCyJeA0iXR606mIS6Sl11IR3mo7Ph7cqFDrM8kKuq+dxmHLhY5m/K8z6nZV
         KnF7r5Dqe7++LZhG/ed9h+hMg/U7DsvRf0yReKYhXnGae2xrjEbqFXl4QOa7z0FBOvIs
         y7Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798753150; x=1799357950;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=e2Itbt/XSpHVchEBHpwfpkUKwgfLDM7QuGDjdC23f/Y=;
        b=PCmuLo4M0dxS+NitvrbaX5VH5eojwKlKutr95mIufinIXIr5BFwuVcJYPpOjvSt2Lw
         3G1p+fhynjwIe7sCxPo3zItQDWU3E2jKyeY0eMZrWHb9t4BCViGqYSm86dI73eFTqtzn
         0OikMPiohSUH00uQJ4BWGkgaogL/JO33GvuJT7wEThxPXHlJT3txC2UazG98G63CNdSr
         tCDJqw8XKdKbaGU6nEU7Xkvu+jVwupBMI5A0M9fIqLHcD7nC/GOVBIqlDN3t+/+tJcwG
         +DhbO8u5o5SYIjPGdLxy3rnIjEaNWQQavEm9C9joJgTfIXl9lM8+9FjUWe9/wPhBZmiU
         1EPg==
X-Forwarded-Encrypted: i=1; AL+hErGrN3um2w69OITM2fQJUG5nXQqSOegrwnveqn3hu3+O/8G5dYNkB3RqQSB/wtOkIU03FU5kfXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWwXra1WfLFg3RMVwIgwSRc49QgSXRem4dIlMiWNiWMlnOJ1zC
	PsVQsGXcBOS32YK1riyoDJUAN9LwSqL9TlS+DQPH+T6Ppt7SLHjrhpOT
X-Gm-Gg: AZFdTZcOGUr4504jIKCt9Nu+dv9VYnl6d9WEVV7OfER7kl8NkyaBD0qv+3CuEuQuA+i
	ZlHo8TXjZZyjA32cTlZQxAJfHvaiEMLpNeQN741Z2ScJ3kNWjjhsmE7BCzrO/XbMF7LBhwShNfY
	DFUqlitSqIKH+mIPKdvI0HaNTNrziNfk/OOZOAc7LPug1VUHBdlbfGCgYL7RcC0SzGstmv9/Vn4
	ypXDAqbNLvbkMw7GF9A+LyOPGvlDvQ8RN410RhkHeD5h2seoONGOAFvRqxhJGIcmMvytp/Lz4v4
	P3f5SO7UWKLL6g3Kcv1F5epvavoBwNKTEGRcY3R0vVxuetVHjts7zWptuTEDRl8KUun2w2rY1SR
	gPVKhG/WSM2T5uuwlR15VLrH1LpelKAPq/lMASs86nAE6hJLsMqECGLbz6jrRYCPYI9jDFtJY8c
	U4prNp0GSe8o/Rc+0NYBVreiYBrLr+7d/3hw+Zw5Y67Rrur0LwWd+18Qh4Dq+lVnTfoNvXee+oC
	96RH+nfNlKoiE543TK7d1FGoMtp2qE71IqKGMM3DsHle/cCVlFTq9oZrHy3eLhgIKg3+kRVo1hq
	9JwMg9qRH1Hxzf/gy7J4veM0gU4RfGJp1nQgSkRex5WOLpeH0htzvw==
X-Received: by 2002:a05:6214:d4c:b0:924:991a:f8f6 with SMTP id 6a1803df08f44-9249fc8afb3mr595334666d6.31.1798753150082;
        Thu, 31 Dec 2026 13:39:10 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249faef6c8sm252753276d6.2.2026.12.31.13.39.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:39:09 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Thu, 31 Dec 2026 16:39:05 -0500
Subject: [PATCH net] ip: do not write fragment headers into cloned
 frag_list members
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-ip_refrag_fraglist_cloned_member_20261231-v1-1-8240cfba6509@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2NUQrCMBBEr1L222CTWkGvIhKSdNuutGnZjSKU3
 t1EwZ+BGd7MbCDIhALXagPGFwktMRt9qCCMLg6oqMseTG3O2jRa0WoZe3aDLTKRJBumJWJnZ5w
 9sv2TfdeYS9u6U60N5L019+j9/bpBxAT3XyhP/8CQykvBvBNUnl0MY4kyeJydJGTY9w9B4K9ir
 wAAAA==
X-Change-ID: 20261231-ip_refrag_fraglist_cloned_member_20261231-fd32955a4012
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
 stable@vger.kernel.org, Nicholas Dudar <main.kalliope@gmail.com>
X-Mailer: b4 0.16.0

The frag_list fast path of ip_do_fragment() and ip6_fragment() writes
the header of each fragment in front of the data of a frag_list member.
It leaves the fast path when the head is cloned, but tests the members
only with skb_shared(). Reassembly makes only the first fragment
private, so when a datagram that was reassembled for connection
tracking is fragmented again, a member can still share its data with a
clone. A packet socket on the receiving device then sees a header built
from the first fragment in place of the bytes that were received.

Take the slow path for a cloned member as well, as for a cloned head.
The copy is paid only while a clone of a member is held: with a packet
socket open on the receiving device, forwarding of refragmented UDP in
a KVM guest was about 5% slower for IPv4 and within the noise for IPv6.
Without such a socket nothing changes.

Found during a search for writes into packet data that a clone may
still share. Reproduced on an unmodified kernel.

Tested in KVM guests on x86_64 with fragments written to a tap device,
a conntrack rule in the forwarding namespace and a packet socket on the
tap. The socket's copy no longer changes, for IPv4 and IPv6. Datagrams
without a cloned member keep the fast path, and the payload is intact
on both paths. netfilter/conntrack_ipip_mtu.sh passes.

Claude Mythos 5.2 assisted with this patch.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Nicholas Dudar <main.kalliope@gmail.com>
---
A report with reproducers follows to the maintainers only.
---
 net/ipv4/ip_output.c  | 8 ++++++--
 net/ipv6/ip6_output.c | 8 ++++++--
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
index cc192ced800a..16575d6205a9 100644
--- a/net/ipv4/ip_output.c
+++ b/net/ipv4/ip_output.c
@@ -840,8 +840,12 @@ int ip_do_fragment(struct net *net, struct sock *sk, struct sk_buff *skb,
 			    skb_headroom(frag) < hlen + ll_rs)
 				goto slow_path_clean;
 
-			/* Partially cloned skb? */
-			if (skb_shared(frag))
+			/* The header of this fragment is written in front of
+			 * its data. Reassembly makes only the first fragment
+			 * private, so a clone can still share the head of a
+			 * member that has a single user.
+			 */
+			if (skb_shared(frag) || skb_cloned(frag))
 				goto slow_path_clean;
 
 			BUG_ON(frag->sk);
diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 9efc336e3a0a..dc91aaa78360 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -978,8 +978,12 @@ int ip6_fragment(struct net *net, struct sock *sk, struct sk_buff *skb,
 			    skb_headroom(frag) < (hlen + hroom + sizeof(struct frag_hdr)))
 				goto slow_path_clean;
 
-			/* Partially cloned skb? */
-			if (skb_shared(frag))
+			/* The header of this fragment is written in front of
+			 * its data. Reassembly makes only the first fragment
+			 * private, so a clone can still share the head of a
+			 * member that has a single user.
+			 */
+			if (skb_shared(frag) || skb_cloned(frag))
 				goto slow_path_clean;
 
 			BUG_ON(frag->sk);

---
base-commit: 32e1a480465c3651c2afcf064910df15726ba5c6
change-id: 20261231-ip_refrag_fraglist_cloned_member_20261231-fd32955a4012

Best regards,
--  
Nicholas Dudar <main.kalliope@gmail.com>

