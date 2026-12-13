Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203132;
	b=Uiz87s4KX/dFZ7BGgszNUFBs/JZjCf1lXMySNTv0CW0uE7dWElgWf+OCGPVF8NQqCQ/4
	 kGzZY7pvuchOR1yyHXETTdkYokfK1oeewnQ5NMxA6pRFksKgwRnH247XZoy8LzYEoay6s
	 787WxPWVblCAQwceoqmIoXZxZNxWZfXTYh6W0nV5whD+L8JrCO8gxf5FHPDNPTBIK9QuS
	 WJlhsv2bW8JkAKa9XBWcecVFDCnVzTIvaOjDItd6y9gwXNRYFL8QsI26lLVaXeJwm93V5
	 HTshX4r7UTnqmT5qxB6bfc/ABlr9I9D5xVSaeRXUylKT/8LkJaHmQ+MCZbIE39dIbWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fgGpx2Y4BKXg8/JpDvojcVseqLGpxXkT9VWnpmDjbuI=;
	b=jEA2nHKVQPvdMgJCgpzIzC7bleMpU7/XJLGEly5KIM5NeYFPo38jBofHJV9OVlTLsq1z
	 KeHFWnFOoHZo5f9kNk7dF7r4+v2zz6MrN2HttafRCbeUBlIrn9WplGN44pnUa7rOdFkqQ
	 exE06YHn6TW2Mdpk6vBaNWH33QDILulL7IMyjg4iHrvTjhq0/LYXRUPO9vc5WK9i7diFW
	 iOz/llFFS6pY5SLcBueCEQKHB/YeGdaKJPmFqMQIIzUnWvYAFb76+5T+ugzUX8DhE6kqc
	 1GdK6wQKo+wXlT04vMG3a86ZITio/XkSddQCG+/wTE/HPnYzJHrZHDrlg3igaP2UgjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfYQBSXm;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D4F8606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D4F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfYQBSXm
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b589050416so3707474c88.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:05:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203131; x=1797807931; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fgGpx2Y4BKXg8/JpDvojcVseqLGpxXkT9VWnpmDjbuI=;
        b=FfYQBSXmjjJf2oeHwR1XvbSJc8hPa7xS4Z6cyLbSN0h/AfaXd5cPhOCU9kek+HeuU9
         J/6hFzEEqfUdWiUNNCDLrl2HDh+OJyc8p6gUx4Iii0THhB2JDYDLkF3ecMRXxMKm/JJB
         hRqK7rYIZGsGfuTPPE2f6MFLZfkoJKpbXiVCw+1na7XQm1uZC4N2W1m2RavG06qKhmFC
         SnB8VMDTk5EUmkvrPzY8vlUVrM3QjqZuOvUfj/r+FVuTiPsvta795zzn2QnOVOFPMxIR
         +XICzPgwR0We9yElaNoLIPPt1cdgOIayOzEuVpodl3KQ6NITbEtmTY6e4Tz31EGEW1k3
         nC2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203131; x=1797807931;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fgGpx2Y4BKXg8/JpDvojcVseqLGpxXkT9VWnpmDjbuI=;
        b=azDO6pgPWVjxVveIJFQo8i5aZORIMrCPJkpNBF1txMwgag91MRT3TmafLS354vLiad
         1qSbM1EbFl1/E3tUKGStETkKTJKwLNMQzm0RV9umd7Ln8r7R/sSZ6Nqk9gEPlmgYSajA
         gk9+yTMMVY+rTTrQcqIg/Yun/ywKMSzHvtWZqrKvi5TUYEi28MkTGxlhwaH/cOzdYUPs
         wfg/pNdf7HVd8YGRE7CzxG2ZnyI+J8UPtE5l1B1zZ5Z5QDgUbC6x35Kr+TSzHGdVTpdT
         dScScjFFUS1WrHFLbGfPwAbPCys3ZksRRSJxu+Lkb6FcYBC44TnKxz3LmeQCxUcIfCsd
         R/nQ==
X-Gm-Message-State: APuU4Z/Orbxw1ztem2z12TToDsT37Tml1kdYEm973eOetIUIUoB8Lxea
	Ok46K2YdOUHKKSx6KYlV7wYosEJkmyvRLT8ktq9ju//vPGG97WLlOQ4vwZ9y6A==
X-Gm-Gg: AZFdTZdO0uD0jl5u6Ab/Ngz9w6YsA+0bF8go2G6Bo+alEMyK8sVR2pTPDy+YbNLr2zw
	D67othjISt46vyhNTj7DHdHcw3HZYZzlEag+6Vi1lLpnljCMPoWvqobXYJcx5caNsEGJgpAuN8I
	CISuoO+ASq85soc/7UVfJpN647chbxu+2eHoxvmPKyrH3DBtqi7wyqZuKH5s01d5NbhWw8jzAEH
	RTWhByxdlpZaFz3ooXGCTazGHZlrV/P/3ywbDJF9KDPm5BjK2pqV6aUQ7U4EjUZBgVFy05GDPFY
	lixuq8ZEP9KhSSztaB1fZWDbG9Mwy2/aCCm+x+otfr6Xz/x1N0qiUVsDuAuh9j74WwfIQ/vVX/n
	XfgJjQVXn65dTDMvYwnepMfCX4iNgdPsehzef/Huaz6ybjO7L1m8OkFuX12S5FtWQWlZcdj6qGu
	Atgjmf1GAu8Qw4toTRQXYOaqQH80mk/ZnEPyX6LSGMBUZOke4TAwAEbye3kLqozKS/m70EvUG/E
	nPjA0GgcLDG91pOmc94NelkCNgpnEWiNi5G734exwLGXuF8e27EPCJ3RDZEavUYy2TOXgqGVaOX
	Y4jnV9l/cd5EKrsk8lBsMSIQKSArrWf+wxbCqjyZGxwyau2SLB/xDaNdv+tacvwZQ9rLsTGpsBo
	xGnKdaisaYN3a4tsGkGq4yJ/5X2yc9NVOoCk0AgqdhXXnjg==
X-Received: by 2002:a05:701a:ccc9:20b0:1b3:b3de:9228 with SMTP id a92af1059eb24-1b62530b74amr2955409c88.8.1797203130670;
        Sun, 13 Dec 2026 15:05:30 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:f1fd:eb00:2fcf:8370])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm17902188c88.10.2026.12.13.15.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:05:30 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 00/15] ip: small fixes
Date: Sun, 13 Dec 2026 15:05:14 -0800
Message-ID: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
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

G'day Stephen and David,

Thanks for reviewing the recent small iproute2 improvements. I've got
quite a backlog of small fixes, so I thought that it might be better
for all of us to do some larger batches for the smaller improvements.
Please let me know if this works ok for you. Here's an example of a
batch.

Thanks in advance,
Dave

Fifteen small corrections to ip. Each was seen with plain commands,
which are in the commit messages. No patch depends on another, so any
of them can be dropped.

 1. seg6: an invalid "hmac" key id is ignored and the route is
    installed with no HMAC.
 2. vti: "ip link change" moves the tunnel to another device when its
    device has an ifindex above 255.
 3. "ip link afstats" exits 0 for a device that does not exist.
 4. ip sr: a secret of 256 characters deletes the key, and a longer
    one is cut short.
 5. ip sr: a 64 byte secret is shown without its last byte.
 6. ip ila: after a parse error an all-zero mapping is added.
 7. ip fou: after a parse error the request is still sent, and the
    kernel's error is printed after ip's own.
 8. ip xfrm: the GRE key filter of "policy list" and "deleteall"
    compares the low 16 bits only.
 9. ip xfrm: "output-mark 0 mask M" adds the state with no output mark.
10. ip l2tp: a session with no cookie is shown with the cookie of the
    session before it.
11. ip l2tp: "add tunnel session" adds the session when the tunnel
    could not be added.
12. macsec: a replay window of 2^31 or more is shown as negative.
13. macsec: a replay window of 4294967295 is refused.
14. ip l2tp: "del tunnel tunnel_id 1 session_id 2" deletes session 2
    and keeps the tunnel.
15. macsec: "address LLADDR" with no port is ignored, and the device
    gets the parent's address and port 0.

Patches 1, 3, 4, 6 and 11 turn an exit status of 0 into an error. In
each the command had not done what was asked. Patch 7 changes an exit
status of 2 to 1.

Patches 14 and 15 are of another kind: each refuses a command that
exits 0 today. They are last so that either can be dropped if the
stricter check is not wanted. What a script that uses such a command
sees after the change is below the line in each.

I will send the testsuite tests for these as a separate series. With
them, 62 rows fail before these patches and none after. Tested on
x86-64; seg6, ila and fou as root in QEMU, the rest in a network
namespace.

Dave Seddon (15):
  ip: seg6: reject an invalid hmac key id
  ip: vti: keep the tunnel's device on change
  ip: link: return the afstats error
  ip: sr: refuse an hmac secret longer than 64 bytes
  ip: sr: show all of a 64 byte hmac secret
  ip: ila: do not send the request after a parse error
  ip: fou: do not send the request after a parse error
  ip: xfrm: match the whole GRE key in policy list and deleteall
  ip: xfrm: send an output-mark of 0 when it has a mask
  ip: l2tp: do not show the previous session's cookie
  ip: l2tp: stop when the tunnel cannot be added
  ip: macsec: show the replay window as unsigned
  ip: macsec: accept a replay window of 4294967295
  ip: l2tp: refuse a session_id with del tunnel
  ip: macsec: refuse an address with no port

 ip/ipfou.c            |  6 ++++--
 ip/ipila.c            |  6 ++++--
 ip/ipl2tp.c           | 20 ++++++++++++++++----
 ip/iplink.c           | 10 ++++------
 ip/ipmacsec.c         | 21 ++++++++++++++-------
 ip/iproute_lwtunnel.c |  6 ++++--
 ip/ipseg6.c           | 17 +++++++++++------
 ip/ipxfrm.c           |  1 +
 ip/link_vti.c         |  2 +-
 ip/link_vti6.c        |  2 +-
 ip/xfrm_state.c       |  2 +-
 11 files changed, 61 insertions(+), 32 deletions(-)

-- 
2.56.0

