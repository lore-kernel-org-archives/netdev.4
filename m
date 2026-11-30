Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.8.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796082778;
	b=FaeRhfkQBB/P4LCEGYo9eS5C9c3kTUtrgGOYS/JS9FcQLaeX5N9pLe/wS0T1Tgw+ojgb
	 c1PHQWErqE6Ww/dcrMwuyfaUnBMRqLOS7wZwIKZ2SCGaexVGvY76bP7+bO3oOpJcYxmxe
	 87i9nZrMfIZYilRdEhKlwahG4/IOVpNWkKh8bTbbxwfEq+uZPsUnjMsRb8pElwqONzOzM
	 dPRb0y+GrgsGzWPWhsoCUu2PwnSBxGT8tEKhAIs4j8/bEs58Gczwdd0Ot0LNtnYKK0ni1
	 Z1YZ+nH9jaIbpdbcc/aVq9mn6tnCLBeKbBP7OFVUB44FB32Iddyvtq08NKGUTelqqeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796082778;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Subject:
	 In-Reply-To:Message-ID:References:MIME-Version:Content-Type:
	 X-Citrus-Version:X-Citrus-ID:X-Citrus-Virus-Scanned:
	 X-Citrus-Spam-Score:X-Citrus-Spam-Report:X-Citrus-Spam:
	 X-Citrus-Trust;
	bh=1wWrCDrS3VYYaF2TEkYTUVOqSDvaSOsbRp0hfSNM5cA=;
	b=Mt5W2p3q8IuMtm6R+JwYfodmc0BbViFJCqHIUJ0OarssRHcDy4zunHfViLg8CrS68Ue6
	 yqWwF8YOMwqp1294DN9HSEJrthBypp5AF8yNTYuS3kx6pMlrqe9CDQrqhtJ4tYkzXrQZs
	 /EkAWbKsRBxk8nSKVOoKVqOJtJRo3A34vcN+zkYTdSr64BAQbGpuMAP8QkMDJ1apaDJmv
	 UnT8/jQU7O33EqX84XKl9a3E6t2L+/8zSoBjRV5z3FF70aoJW7Xl7s17Aol5PlK/aYJvG
	 Mk1n90g+cFEhfL2Tz+JjAVtUXP9xwisUgzSzA/rNnUSTxEwxSjQeAgHqoqE1F6CP+7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrus-it.co.uk;
	spf=pass smtp.mailfrom=citrus-it.co.uk;
	dkim=pass header.d=citrus-it.co.uk header.i=@citrus-it.co.uk header.a=rsa-sha256 header.s=moruga header.b=DWHM+1bG;
	arc=none smtp.remote-ip=159.8.160.46
Received: from mail.citrus-it.net (trinidad.citrus-it.net [159.8.160.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568D7606A31A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 23:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 568D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=citrus-it.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrus-it.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=citrus-it.co.uk header.i=@citrus-it.co.uk header.a=rsa-sha256 header.s=moruga header.b=DWHM+1bG
Authentication-Results: citrusmail; dkim=pass header.i=@citrus-it.co.uk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=citrus-it.co.uk;
	s=moruga; t=1796082775;
	bh=IoFxkR5h7Kg1SxOKhMu54+M5JURzr2a9LwTROIyGLSc=;
	h=Date:From:To:Subject:In-Reply-To:Message-ID:References:
	 MIME-Version:Content-Type;
	b=DWHM+1bGWMLaGotzwqBqnj8Hx2sOWlcTAAxNX26iDGpT4gdFewGClu8G5gUePsLL6
	 QfXjAU4FOxIu8X3r87D3ExwkAQhErFzyPMo0oFJfGm8q4jMp28YgrD/mfdTUt6/ifT
	 1BrbTZlxrf/s6/htCY6xLNP4x8paqwwJX0Dn1r2E=
Received: from lon-desk-duncan.acdt.co.uk (management.acdesktop.uk [159.122.228.254])
	(authenticated)
	by mail.citrus-it.net with ESMTPSA id 6AUNqsZ5006968
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 23:52:55 GMT
Date: Mon, 30 Nov 2026 23:52:51 +0000 (GMT Standard Time)
From: Duncan Austin <da@citrus-it.co.uk>
To: netdev@vger.kernel.org
Subject: Re: [BUG] xfrm: iptfs: reassembled inner packets end with the outer
 frame's Ethernet header (virtio-net, 7.0 to 7.4-rc5)
In-Reply-To: <7d11f88c-64d5-8790-8911-0f8544503e71@citrus-it.co.uk>
Message-ID: <57705a2a-86ba-34b2-e4fe-925dd1a87e1d@citrus-it.co.uk>
References: <7d11f88c-64d5-8790-8911-0f8544503e71@citrus-it.co.uk>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset=US-ASCII
X-Citrus-Version: 6.0.708f41c
X-Citrus-ID: 106AUNqsZ5006968
X-Citrus-Virus-Scanned: Clean
X-Citrus-Spam-Score: -3.3
X-Citrus-Spam-Report: ALL_TRUSTED -0.01,SMTP_AUTH -3.3
X-Citrus-Spam: False
X-Citrus-Trust: Trusted

Follow-up with a controlled comparison: same receiver (second VM, 
7.0.0-44), same path and peer, only the inner test VM MTU changed.
   inner MTU 1350 (1,400-byte VXLAN, not split):
     750/650 Mbit/s down/up, XfrmInIptfsError +0 in 20 s, no damaged
     packets in the capture comparison
   inner MTU 1500 (1,550-byte VXLAN, split):
     650/8 Mbit/s down/up, XfrmInIptfsError +12,337 in 20 s, tail damage
     with the same signature, e.g. a 1426-byte packet whose last 12 bytes
     are
       11 3f 9e 8f 00 c0 89 4b 50 08 08 00
     (end of the receiving NIC's own MAC bc:24:11:3f:9e:8f, the
     upstream router's MAC, ethertype 08 00)

So on this setup the corruption is specific to inner packets that
IP-TFS splits across two outer packets.
-- 
Citrus IT Limited | +44 (0)333 0124 007 | enquiries@citrus-it.co.uk
Rock House Farm | Green Moor | Wortley | Sheffield | S35 7DQ
Registered in England and Wales | Company number 4899123

