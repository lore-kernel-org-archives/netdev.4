Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065875;
	b=O4QRI/6Xt9zK9nJDo/iOTSpYkAhjaaNg278Wbi0nNmNiJmbrqKl/WoXqaziXvwrSMs+I
	 srIyWfHHprjegHHYZsDpkbeBAfn2Qfwk+b5ystFCNA9fKlc9ietukE3ymVUggXyQ17gfm
	 hB+xrEWybQBiGzc/z0Oz5vhg6RfvBBU0oCiZKI34b1gJ1V9QPwm0XGQ+DE6H6+zqb2TEb
	 lQ4vuSKsp7GHBrwUAVOBuqkhY+ujpl+B/JKeycHnjKNbzrSgGwXaT/zJW54GQYUUv4j49
	 u7wxka8PzaCEpcmGn4ccW/RiZCBENiP+coDGIsHvcUQtFpKiKaDKWJNRHFfBoMjdR7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uPEuW2Qpucxi4/f5+aUx28L6/KkTnUjcNob3vM1q5bw=;
	b=rGwV9MocqiQ/1D7KYV5V+uH1yPfeS9vmYhsnTg8873QM2r6FE3/QzymeS7Hm1nr/JM+v
	 L5s7yp7vk4RIlfh1tHZxDQIQpXWsKgOO4Qw8+1kjJUPmikbBSX36yi1Mc26XlVjRONc6u
	 icQskZ3YLpuKauY4OOONpwTLvA6ZXv5DeaZ7KD9udTqxDOi2yMtRNFQntyZD61+rtM2Qj
	 AsbeuwHcxALxLU4E0XC9Vo6PKuERkLy0X/xps/T/9Zypm0GXHtbikad+5IAGJ17yNadZ3
	 d3iqLdOcCAG+kdPuSqjan3z/93Santu570VdHSF+2RkmAZKU2zww7HQ2ZHchdXPNpbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Ktf/asYw";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 911E3606A320
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 911E3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ktf/asYw
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so122821a91.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:11:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796065874; x=1796670674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uPEuW2Qpucxi4/f5+aUx28L6/KkTnUjcNob3vM1q5bw=;
        b=Ktf/asYwJZcxLKb5bMPdjT7eXkA88JswGKV/dca1SMZHdEj7Cb3H1615o/4EjwWegO
         wK9AZywJdBzudieQZzBWQrIUcIwTpMyw4g1Pgw89Lw5v4VPOa7ON1tRPICTQXjTq1fVm
         23bEVST7hQM08oXn/8By63zyOXBqAJt8jvSqqcPwzuVdkooSXGrTZw8GfmUpej6wS9q9
         DJx0kK0mnlsjYITAspMG8nAz3pxNREA1Ba9PMVF9yXPYlgvDJ31vuY6zJLCsgLF+Tmco
         iP7Yb7TWL5lxLEIIoDEQp2DLWrTHFbsdhOK9qwZ7YScXnCM/+63Izn8+YuVKm5+NOylk
         iP6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065874; x=1796670674;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uPEuW2Qpucxi4/f5+aUx28L6/KkTnUjcNob3vM1q5bw=;
        b=rG1AL8KsqUKZ3Dqr0gZGPhESWTJSGFxEoRbWA+wy0jtpP0W3USnUfwvb/HYcRK6I5R
         9P8eBDZsg3gueSrcNElJg3ZSobfo0sfhqgsqSDBV3tVTjGgBtiYTz/5WcSbgMVBTsNty
         /Ota5hDZvOl/uOKcaRh4AX2Yu2Cu17EeSY5stHI5zb3IEZUb7eVRiXs8kjo6dRcouz4I
         zGRTjQ8Ss++ubSGNFJZ1WILnGrO0YaxKJTGH1rf+sKNpSdB4kXGxHC0DDBcaXT8FMFCf
         4pwQwjd3bBCPQ/svQ+3kf8qvRk/oM1zSH6+4wNpHwrUA8PUH+u/u0DyhiQzq5Ho6pV4A
         8NgQ==
X-Gm-Message-State: APuU4Z9CtlneOe46tBpFfk2Uu+GRwlcpGabnRoKwifAYZpSOby/AOwUw
	w2YU6TbjF/X8q62xieTdxu86Wu4qscJdGVlGCA6/TSU57tqzk0fjuiPDDzFAAiCLPHHGutVftQ9
	gOnLR2ww=
X-Gm-Gg: AZFdTZdHYp1ghyFsTaVmcWflshrhwCZG/nY4gBmpCEcXmwU4/Kq9SaoNjlVhh5T3ZaD
	vl7LyeNJtlsuCdITyLrl/3ocdUJuI7UG+N8Aok3HCCiqiLDL/uxRSAaFyeS+eyM9xucwAIA03Fl
	uQtxFEX8aFqbuwbxrG81fOU/aU3AUZiORkPXJnNySS/mdBksdKTBlQ4p2t9Ylzzp8/M5ptiL2C8
	n/N1YCg4O7j3RCa491Zow71HyarXElJfp0j5tQ1L620KEXvYVH6/my1s/MbOs8RbIUzU0hLF8t/
	TZ/0Cijvrs9/l4a0gJZOqfdo9AkDBAoXoXrnPiYaLhtBRSM+6xEjKgNdHQXvdAtmpfXnKJZKSCO
	qeyxByjATbdFlJEFIDVxyoM3VULuKxVbVja1asHuyOZReYA0vFo5ki4OPNqwCNODqkD/QfEUulq
	98xwbqbdckULnYyQtfKaPY3da5ag2+5AIWamy+WRD/JntnHN+JbuHOxG/882h4ogObBbOCf68Oc
	ciFySsmdTSkYQ9fZp+Ei+415npF/X4GQuiyTSj8MicvrytmA8fFt5gKxkWbq0cI0m1u0C8aqPcK
	S12xD+Kpp3Nn4uvImlqhbJ7EGPUjMnIok8N/0aOjNZyj3uow/+x4sgEXzPB9nMkD2wMp
X-Received: by 2002:a17:90b:2cce:b0:3ac:928a:68ce with SMTP id 98e67ed59e1d1-3b41c95e0ecmr22479518a91.33.1796065873822;
        Mon, 30 Nov 2026 11:11:13 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm55591195a91.3.2026.11.30.11.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:11:13 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 00/10] fix shadowed variable warnings
Date: Mon, 30 Nov 2026 10:47:01 -0800
Message-ID: <20261130184752.545119-1-stephen@networkplumber.org>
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

Shadowed variables cause bugs. Fix the ones already in the tree, then
turn on -Wshadow so new ones don't get in.

Stephen Hemminger (10):
  xfrm: rename shadowed SA direction local
  ip address: rename the shadowed parameter of ipaddr_reset_filter()
  lib: rename parameters that shadow globals
  xfrm: rename local netlink handles that shadow the global rth
  tc: rename and drop shadowing locals
  ip: rename and drop shadowing locals
  ifstat: rename shadowing local
  bridge, devlink, rdma: rename shadowing locals
  ss: fix shadowed variable warnings
  Makefile: enable shadowed variable warnings

 Makefile             |  2 +-
 bridge/mdb.c         |  6 ++--
 devlink/devlink.c    | 16 ++++-----
 include/color.h      |  2 +-
 include/json_print.h | 10 +++---
 ip/ip_common.h       |  2 +-
 ip/ipaddress.c       | 16 ++++-----
 ip/ipnexthop.c       |  1 -
 ip/iproute.c         |  4 +--
 ip/ipxfrm.c          |  8 ++---
 ip/xfrm_policy.c     | 81 ++++++++++++++++++++++----------------------
 ip/xfrm_state.c      | 69 +++++++++++++++++++------------------
 lib/color.c          |  4 +--
 lib/json_print.c     | 18 +++++-----
 misc/ifstat.c        |  4 +--
 rdma/rdma.c          | 20 +++++------
 ss/inet.c            | 11 +++---
 ss/tcp.c             |  6 ++--
 tc/f_route.c         |  1 -
 tc/m_pedit.c         |  2 --
 tc/tc_monitor.c      | 12 +++----
 21 files changed, 144 insertions(+), 151 deletions(-)

-- 
2.53.0

