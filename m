Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801138;
	b=zhtM4JOvNbv+y5OHviIqyeK4PZh8TwtbCylqvSy7DMERHLyXXJK63oESAxc9yomk4Q/0
	 O39RxBjaTvz8rLM744HfS9UT7TRYRunrjSgF0WQeET2dQWxmTkFH1CYDPe2tS3nE6kYs0
	 FBfkn4+zbyjLQOHrc13tyk2iRpxJpL94Lc8vJ5vkb1Y5fLKhLRyprKMhUxvBpELSFcImH
	 CxWVQoRbcAx2Qs4S+8V24ciIS53V0f5I55KJ5APRJEeEWo+ZTcdfi0wpPEDpuDnzTajyN
	 qd8Ei1BojwUfMf1n53SnQONqY3fN6OeJMGGQeQE9NzwElyZ9lhtd6Udsxx7f8On6LgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MDKZQSQGGyuiiOy8JKCDGvi7hzfHj6jjKfRMp5iqitc=;
	b=zbLZYCpCJ4hAeTrafCwRebum4w9sG9Vms0ociP9r5JxT7Ry4N4g9m5ByysYPOYRYflAN
	 eXnUeCR6g6IBLIpFop54eLusSYFrgzdKdzEMyHoA4hv0StyYOYq94Cqj9mrD8clSRNeL4
	 tytYOnPLRa6s7VeYOn6JBKtnwdk4fSD84dGHBCBwh5Jqf5j8DAsPDfFe7xcRz0ASlf7so
	 qQJbTmbGRkfYjQJVjNohDGbajYrU5sZhwOJ1vkvq0V46uCs3VxOxMaewe+psWBrrmu1cV
	 8y84F+1tsn6vfVnvPBSadczXSZT2BAlS97iZDsYAgXGPeHaNIgcwrg/EmkbsZxCW7QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mangoboost.io;
	spf=pass smtp.mailfrom=mangoboost.io;
	dkim=pass header.d=mangoboost.io header.i=@mangoboost.io header.a=rsa-sha256 header.s=google header.b=N6ozgGe6;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D80606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 07:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95D80606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mangoboost.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mangoboost.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mangoboost.io header.i=@mangoboost.io header.a=rsa-sha256 header.s=google header.b=N6ozgGe6
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ccca948203aso234868a12.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 23:25:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mangoboost.io; s=google; t=1796801137; x=1797405937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MDKZQSQGGyuiiOy8JKCDGvi7hzfHj6jjKfRMp5iqitc=;
        b=N6ozgGe66CpG2ANKrHCw1ZqrQ1ffs5F+W8z1OcPVM7bByOr1Alf75RvBgK3yPwAlAG
         ZViNxuEQ4pS6Gndc1++2tFFEtuZJtQP73SnVr8hJWrnTqx58K2Noby5318wETWMPJ0I3
         c74Y2CKfSXUPkx/22qmz1o6tbO15UvJo1MtCM2okrojVmdBSvRl8enPNK+dk7GfqjJkQ
         GCym4YEeJe4VFXme9TI+mRw6wAZ+MmY1kG8T+02A4Nv7NTCstCWC0ak8WAIH+TiqbCCO
         H19zbSjVfp8ybeeo7HyRpJQ4hIPv6dfYrMx/8KGnF2fV4sve2WIzzy4lP1pyN98FPMCq
         xLIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801137; x=1797405937;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDKZQSQGGyuiiOy8JKCDGvi7hzfHj6jjKfRMp5iqitc=;
        b=CUIE4WqY1QKtpzZsaWq99RKAYLPjpbVyay3+NwBcaPELb6pLbVxpWodCqkVkbS1vk6
         foT4ko//7c7VAOUjBjnMS8qACd/unOMEYyeHTE15lbrDTYZI1f9ymVTd6JOjfMlXL2Ox
         bia/5aVNkyt7+Egc2SD1Sbe8ojgxzRV5nCm3EJDeIzgF58kOWKwYjNNX6gg3QqIOaA5J
         G07OK1nVtZYxeYNF88OMCp3IdBybyebhFRrdcP8BDlFqLZ0BFt9e0DwkXEQGEuwGZYxU
         UUz9FDkh9tPpmi7bmkNmf8HLmjMcD3Gg9LIeriWVy3GZN71InbXthcfOfD9dniYibc0n
         UzkA==
X-Forwarded-Encrypted: i=1; AL+hErFLNjDj955PCT7IcN03bNne2hNRHfdZ93V/1xqB0EUqokpW1TdPD15DmvGHJ1NuitHQTBgUjZI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wvPSv1lh1D/vwNNncSjGuWOIUlOzg5ahCHGKLbSabvnB92Frx
	OylQNt23wxE6gFDnYq9gpknhhJt9QijTllGSeGRyg1woy7oTrPb1udwWJd1jWiZxSPg=
X-Gm-Gg: AZFdTZe47XWEW5E1chgyqv0I9bMxEWsZ/jfeYvxhgrpio9Ti5Da8YXj+ir9Pb+2Hd6o
	gds3LmmKoNHFlbSn1h58Q8p+6xw3tYaeaW5Gb+jArPnJznZAUtkQ5eS1VEpXRREURExJrHTt55Q
	1PGYdMoP0df3WNILzVGNyzI4PqKQkxf7oM85rtFSxYNFduE60u5P/b0XWveovyUogO+03pqFTwv
	D0Sk0EaqKpuQK0tpOV8OP9Nsm0OaY/rgk86wWUSfbDans7/rzkVMnuwXC4223RntUQVdlgB2w/4
	MT64RQ6hfinl2yOkK3Ff6KEG9FKZD3PxyTcHYtpyBc4Ge1QEJiJKHZVfZ+OJkw5Qr6sIiD+QRwF
	ixnWaPPkO5opv5yEjXtAuV8U3/x8k9jYsTSfOz9J1pDE9F4puHoR6gazMajajHB/zl2DPDmV59h
	FrK2vO2uBqM9QawLYXAH8+pgyGWJVRECmw1zUSn9sjbvMynE9gO8eWoNpwtEji05+vWr5TodX3y
	+2t5XU2ry1aAR4xsz2qQF4dHSkUFbgpTBZtoX/GF6pNfndKj2eCzphI6Xf+llE8wjiPJ8x+vGGE
	3EyKv/6mNA4Y62hHvZWdW7G1PBpWunA0T92CAHk=
X-Received: by 2002:a05:6a21:3292:b0:3e2:ac91:6bae with SMTP id adf61e73a8af0-41c5c3b7f99mr1832654637.85.1796801136778;
        Tue, 08 Dec 2026 23:25:36 -0800 (PST)
Received: from hjkim.. ([114.29.144.232])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17475d119sm915258a12.30.2026.12.08.23.25.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:25:36 -0800 (PST)
From: Hyunjun Kim <hyunjun@mangoboost.io>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>,
	netdev@vger.kernel.org
Cc: Hyunjun Kim <hyunjun@mangoboost.io>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net] net: mctp: handle TAG2 ioctls in compat mode
Date: Wed,  9 Dec 2026 07:25:16 +0000
Message-ID: <20261209072519.75748-1-hyunjun@mangoboost.io>
X-Mailer: git-send-email 2.43.0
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

The native ioctl handler supports the TAG2 allocation and release
commands, but the compat handler only forwards the original commands.
This leaves 32-bit applications unable to use TAG2 ioctls on a 64-bit
kernel.

Forward both TAG2 commands through the existing compat pointer
conversion and ioctl handler.

Built the kernel and booted it in QEMU with CONFIG_COMPAT=y and
CONFIG_MCTP=y. A statically linked 32-bit test program successfully
allocated and released a TAG2.

Fixes: c16d2380e8fd ("net: mctp: provide a more specific tag allocation ioctl")
Signed-off-by: Hyunjun Kim <hyunjun@mangoboost.io>
---
 net/mctp/af_mctp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mctp/af_mctp.c b/net/mctp/af_mctp.c
index aa22c0860..bde561dd7 100644
--- a/net/mctp/af_mctp.c
+++ b/net/mctp/af_mctp.c
@@ -618,6 +618,8 @@ static int mctp_compat_ioctl(struct socket *sock, unsigned int cmd,
 	/* These have compatible ptr layouts */
 	case SIOCMCTPALLOCTAG:
 	case SIOCMCTPDROPTAG:
+	case SIOCMCTPALLOCTAG2:
+	case SIOCMCTPDROPTAG2:
 		return mctp_ioctl(sock, cmd, (unsigned long)argp);
 	}
 
-- 
2.43.0

