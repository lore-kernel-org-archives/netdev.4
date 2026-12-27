Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383512;
	b=ctgKOVynhCFTkJA4Iezl4+9rivlmAv0qrykzTbhxt8mNF9G5ruSu+Adg1Rms1NJfD/cJ
	 7VQUD7o6T+UauOrZzfollyYk0RploroF25DG5B3wPgTPvvhnZO+kSTPxKWCGTy3IEzr/S
	 vGSel8Q2kS2wBJRQrhCeEjyo7hkDiqeFaYBHlx7IgdeKgdlDrDpe2mDKbA3zdfoc1r4ZJ
	 G4Uj4ACS9OUq4bMOGdmxO2YuAt/M5XnpPiZsWzVPBAqhAJoxd+8vfK51QMknd+zD1/WpN
	 vGQiA6rHKOBM8ncxtqgylr+6ftRPKe9Klyoyg5j3mQPaLjBcrK3Mxed+u3E8KkUHB8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=QFYgCiIdIquzP5ZoUg0QedU/cxKucc2haFIQHmkjyZ8=;
	b=tf16mpzyxrzfIOwPjMBRZ9EVVIUJlqZ7Nlas4K6LQVxjeGjOrBdhdh51N2qY273nztUd
	 wO7wChjRFIahDAevtvw7yi35kYuImnbIqYP18otkBjYpDTizXgHmrMXGHj8/dAt+MplHu
	 MCN+Bhav+8tWpl1/brX5OQYM895ZUrZzDkl2UwUBq4eLJJAwDDG2DV5tVUvZsXxa4Aoo+
	 KOmbA6ekVoR+8yG5+gIt3QQWNNc48M7Ac5GpI91I1bMz39bd2dxFCrQu/Xu0oXvF3X4FU
	 UkMYG+SIJuK4xbVV6vIGI0S7CRHIU5unAjaJb3TjvGh+iFWrVTH+NWvXNE0sBv9CPlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moAN0qT1;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E7A606A323
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 14:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69E7A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moAN0qT1
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so1994104a91.1
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 06:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383511; x=1798988311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QFYgCiIdIquzP5ZoUg0QedU/cxKucc2haFIQHmkjyZ8=;
        b=moAN0qT1hh1S/Te/2lCozNKG3N/AOSmuNvh4T8xBKFVBnNZqWfzy74q1SY6kLQPIbK
         BZkVVYINtDcQ/j9cycGWVPQM5HQt80DGPyTUvxtQiuj0aaI+FBzb7FstVESlH3iAYoED
         ruSkS0B0YOMK6+aLFZayf9EeUvD2v601/WjUGY7NX8mUXhbIa9B76qLy7B5y8pMgD+9p
         bOwL5ubOv9Fy8c6mnpbIdZhN3lLKR87YjRPYPznCqm/9woMEhtf9bJNyhr9zInK9ixz7
         BHCsjg2Q3A9iM1I3QAvussVuvjTu4jyIzDVZJMpQlBHiijggjehFG6ZnXyxtb7r5pc+g
         ZxTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383511; x=1798988311;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QFYgCiIdIquzP5ZoUg0QedU/cxKucc2haFIQHmkjyZ8=;
        b=GSSl7Dr7GyuwkwRbJ25hZKEhUPdYCgvQiHcqadPrCVUY0+2FqwilyJ9BsMVqw1SqDN
         A2tyG0FaCvS/+pIVjEdos+TK3TcxJTaimdHyiTbIhOJ8ryq44S+SN1wrbKakXMTxO5DI
         kAoni0tUX/QXusgXx8rgWL8Xncf9+a29KH9hZzkK4Dgl3Mw5VX0XT6eggVEq3xAb/fYG
         vOPreGTRfzngM0NHnuOVS2saviLrJJNQ31ganXa/OKtVjesRQmT7F/bvknb5qxHHWpHy
         SjD/RSPpcZXBZoZddv5TkiPdE+LU+UT5eO5m8kvViLOKWIoeG1+3Kwc7KCp4phxR3/wy
         eh4A==
X-Gm-Message-State: AB4q+uFKl7HOd/94hLosHSCiz8ekuKcmOPG2inqEEif73QILV8Nxn5xH
	Fvu/WPeczYGrYBOfJcl/pbQlgrpuSoDfaaxUxkFGuCU6oU7AAExsRjNAlJf/bOxT1y8=
X-Gm-Gg: AZFdTZdOkxkH3J3z3TX0bXjn41So74C8uukL6iE/s5ADMWIFwOWSAPUxGaVdeUtgDio
	D6NfKPthjK2OdCvLVriBqfBZXFjUJ7ibPrSe/pYTt0aGwzCcPilK0f44w3bM6S459gFzi5dtVYC
	2ZTogHWk3hRAj1C8mxXsZmwfyQWe6BEc8KA3t1MAwHX5+digNBJN9cJKdQzTPOfPpKqlMzZaj7Q
	WgPJP81YhV/ZvSENwqkSbKXv/797Ocip4WDLC3vCOg112P7aQ0q0QFnb3VGgzGz0fAPmmybTeaf
	qsn9K4wtGGQkauHlVGeDR60TfGvX1J7H2JzjoV60XMp4/9VFQ0FP5ja8WzfMwj0ueZ7EERas7WR
	xecxI5T1+qD9H97q5Btlzk+DcDwMSIxoM5Ksk6OBK5MLEd4sHO9RY2PDdSbLsuosJFzMJxnuwk0
	WdU0jVfyuTzOF+Ghmb5PXT8jbh7pkgnT9Yeke+CvTx5lx7DZHf9k8M1jEMCzYe7iQLe+GhMijal
	3GQlHafnVLp32caZYfhn9MlMjgkG/t1IfqmSuj2jm1yoMVxT8qyYXw6cTrq6L/mhoBR/hI/av9E
	/JcKuLSVdm8OtIBIrP1cZsY0bHZDAeZckUon13/ZPi4FCA5QkNhHCFaAUZGOy1xCFw1mJ7LC4Lg
	aUKuADqav+6bJmweq6qTR/YyvAPCsFQA10jbJueU31GcO3prVBkwkGmu91jcG2yg0k+f84DoVO4
	2Q2T+p24bq5TIdjjC5noS/7EB0OdG3sRgwPlC2gnzB8VMrbZd7
X-Received: by 2002:a17:90a:b104:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3bbbb48b5eemr9785475a91.20.1798383510506;
        Sun, 27 Dec 2026 06:58:30 -0800 (PST)
Received: from manbing-B360-AORUS-GAMING-3-WIFI.dynamic.kbronet.com.tw (180-177-201-98.dynamic.kbronet.com.tw. [180.177.201.98])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm20700924a91.6.2026.12.27.06.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 06:58:30 -0800 (PST)
From: Eren Chou <manbing3@gmail.com>
To: netdev@vger.kernel.org
Cc: Jay Vosburgh <jv@jvosburgh.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Stanislav Fomichev <sdf.kernel@gmail.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	Eren Chou <manbing3@gmail.com>
Subject: [PATCH net v4 0/2] net: annotate data-races around dev->flags
Date: Sun, 27 Dec 2026 22:58:09 +0800
Message-ID: <20261227145811.1464203-1-manbing3@gmail.com>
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

syzbot reported a KCSAN data-race on dev->flags between __dev_open()
and the RoCE GID code. Patch 1 fixes the reported race by annotating the
net/core writers and the bond helpers that read dev->flags. Patch 2
annotates the bonding writers of IFF_MASTER and IFF_SLAVE, the bits that
those helpers test.

Compile-tested only; not verified against the syzbot reproducer.

v4:
 - add patch 2 to convert the bonding writers
 - patch 1: update the commit message to refer to patch 2 (no code change)

v3: https://lore.kernel.org/netdev/20261223001140.1940787-1-manbing3@gmail.com/
v2: https://lore.kernel.org/all/20261216232740.1787637-1-manbing3@gmail.com/
v1: https://lore.kernel.org/all/20261215152734.1478335-1-manbing3@gmail.com/

Eren Chou (2):
  net: annotate data-races around dev->flags
  bonding: annotate data-races around dev->flags

 drivers/net/bonding/bond_main.c | 11 ++++++-----
 include/linux/netdevice.h       |  6 ++++--
 net/core/dev.c                  | 11 ++++++-----
 net/core/dev.h                  |  4 ++--
 4 files changed, 18 insertions(+), 14 deletions(-)


base-commit: 093f2c353462d1bdd8d38f9ca08c4304dbc02a3b
-- 
2.43.0

