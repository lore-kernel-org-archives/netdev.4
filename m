Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679162;
	b=27F8/V77zXqbIEoLKoHf+3chN2+ypMsQSFxRbZdAQVbhJm9cW1NbrLX0jVxcR/SL04Ly
	 jgLiwDPAFHdryOiAavDEwvOaY8F6ejYw5nbj5qxtp15GwPIaXF1Gk72rM3i4ltwnhebhR
	 MbJqPH886BzDV4jCdmTWNU5rSIA6WMIyJVUARIpNWKl7mDiflNWzBu6f3TMsT96WMWCoY
	 dBorKTwViot4CJkc0JRKJwm+K6yvQEW64HSZ73ZeR061DdHvf7CAgEHCuHtbNGKWszfTF
	 zEP/d2uc8Jmc835xaTvESHTpAD1oHUyJnZv/5YCgA293b4Ec7QqqORulF2HsAEmfcuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=klKmX9oRhio4iC1irGzRG5IvZHtU7TBbDSUlK03tJzk=;
	b=wZWLu6H1rdORo2cduKJSzDjv7i1ftXExJKn6Cc6QCavWPeHp0Yco6xlJHSEaNciqe0z5
	 6CBRbb6C/CRszD3Hdh1RDI7r/hLSgsSH836iA9LYO23N4fLWEQHj0HTdoYAK4ZM/fKNvR
	 ZrAXn9yQBL8C714/WkdcTrdfBJpN8ZAUR9zyvZrLOzonYgAzNtEozKIGi6ZgcGMvdfTqn
	 meBb7MF4/iUJ6R6Zj7PGKCdB8Skmeu01d6u21S/Cd6fe8ZBIy+NYjRNLfz1zLz38/irIk
	 iqfcLtioRIhn6Gt+uK7WQQZwQSY/5K14VX3aEwY/WcKQEw5qXzZLEeZjqoJynah2UCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SRZ1D7U7;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA86606A333
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 21:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA86606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SRZ1D7U7
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so5611476c88.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 13:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679161; x=1797283961; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=klKmX9oRhio4iC1irGzRG5IvZHtU7TBbDSUlK03tJzk=;
        b=SRZ1D7U7eB700qg/8eWQyj5uMAxpqiLt7GjqS8Him9xc7HeUzAVKqcuhOxxqQXAQWh
         H+91JtafhwbcGU3boxrPByD+lkVRJNt0aTkaLfaYODQHjlBGay04M19COBZ6gvLQPLsC
         O5UBqLcrxjHcjcyFsBQzzYgMQjhUPxBx5Au1fdFr/JDNEbLCdfMIBx6gHuIGYzeBnILQ
         eHTxoo/fgla/hqQgMJBKYZAo7zKgT6EmG80u4pH1V5Z8hkTtVm7mIqNMgp7TX+7NCbIs
         tkn8K+MfUH8uxBkcGchXjuvlL1waXumTAWEvJYem70CaVtiushaEg2c1vPNOwnpRResb
         NDCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679161; x=1797283961;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=klKmX9oRhio4iC1irGzRG5IvZHtU7TBbDSUlK03tJzk=;
        b=i0FH+0VYTg3vRt98tyiiCmy5DqHMIsGMxUwbP/vGS+dCV9IHvQ7aBY1pc+HAJql4UH
         CxSxl+OSOEWJjdPFTN1LX62ZX777jZ3SxfCPiwvXLXVq7hmsmptU3C8tn1NfFipHNfgJ
         OpX1fSl9YSsvyv/GUtYrFYGtYlG29TTpEtLO/PyMKA6nma06PSJpab0JEWWUeJvoCWff
         tvJz93lr/wc60CYGdd4K57v9ECaAniq3ogBQ+MWlu2rqGsjEZ+1egEQVP0uJJlyr8yrN
         fNrU/qqttWNOmGUqykbGpC+ceT17E7Oc7hBDq2YWppo7gBCGCmGggH+nbXB2nhXzXbUz
         3ADg==
X-Forwarded-Encrypted: i=1; AL+hErHsdNAGXv2mmuneusKUwJqKSKTZG7Rmjx3DSWyEv0hdEfVyMWnIS9kDYrYwPjIyXL+g60qw4yk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvgbjea7QulTY3cJWW5vrFIKYVW21W9W/8TPp9ZgmqFw3HkLN/
	iVFD6pFK5PRYv4L255JkGfJP4nn8iSbanxtB+V+INTuNnvJap2k7Kl6UAl0CbMBZgOY=
X-Gm-Gg: AZFdTZflUM5Dscb2cpX0dMAYoSw0XPBSpGowEx53jOrFVox5VxuCrCTZ28BovKB9PQB
	0pJFGTFz8HhQbreaChVb8k46F+yTXCLsuBNEt38a2mKtmZ1BUbj/ukUreHBTc1u2O+r8MFPuRBs
	YOrc4yltRfk8pQT1DiYl/mTBtAM2cHkcr5mpsyivmXay15I63cyo0M9zn+tD9QMXELvKdOhv+Kn
	LTUXgL+BqvshkZQBEG8foJUufRQAQYqY9swWpKSOmSfrYlgDcOLFycv6zWE4uyEAOyjinZtrH9d
	4aBhoOc1maXFKwh5KPCD6yttR+w+PBHy1X7T+dubOinqWmhayr34RhGRMLgj1oPUZEZQzIrMh0E
	O5XBogw7wrF4yjw2VliB2pEw1MfbpVQ4rnTxuSTY/PQsktdZoOz6wCyg6rUhj10I0oVj2qJ9AyV
	1UKqnrg8qf6CXHcXUIeyssFmC2leTMeJrR535c6wl8OHqetE/0xOqAKihbCi2DfwjnLCu37JbqB
	tdlPs/tZ8Iydq2nN913OO1X0ga8hl7p0vXJCI7OE904iwuFQ7dUdPGtjI6mtZP57yu4PELyCnQ/
	jp/BpVmjBXtMeIUXTcVNyKrRVE7X3EiO6NpLINmd8FvFzQ6Baj5ArdBEWmLgtjdMu/ANNmqDX3N
	7O5m+OBOqOngh2WrdH0lRvx0ogHgbUC25T6Y6M/95xOWpkGEQZw==
X-Received: by 2002:a05:7300:d10a:b0:386:b896:319c with SMTP id 5a478bee46e88-387522101a7mr12443900eec.35.1796679160841;
        Mon, 07 Dec 2026 13:32:40 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm46056721eec.5.2026.12.07.13.32.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:32:40 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
Date: Mon, 07 Dec 2026 14:32:38 -0700
Message-Id: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMOw6AIBAA0auYrSUBCki8irEAXHUt0AD+Qry7q
 OUrZjJEDIQRmipDwJ0iLb5A1BW4yfgRGfXFILlUQnLN/HIYSiyli9nBKW2V0MZxKMEacKDzm7X
 d77jZGV16D3DfD7norsduAAAA
X-Change-ID: 20261207-nowait-tty-bfc67b617ac0
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>, 
 Willem de Bruijn <willemb@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-bluetooth@vger.kernel.org, 
 linux-input@vger.kernel.org, linux-ppp@vger.kernel.org, 
 netdev@vger.kernel.org, linux-serial@vger.kernel.org, 
 oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
X-Mailer: b4 0.15.2

Hi,

ttys have no way of being told that a single read or write shouldn't
block. IOCB_NOWAIT is never looked at, and the files don't set
FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
io-wq or issues it inline once poll says the tty is ready, where it can
then sleep in io_uring_enter().

Patches 1-2 are prep. The line discipline read and write ops get the
kiocb rather than the file, and the read op becomes an iov_iter based
one, which gets rid of the 64 byte bounce loop and the cookie
continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
failing a nowait write with -EINTR because io_uring task work is
pending, and patch 6 adds a selftest for the io_uring case.

One behavior change to note from patch 2: with VMIN above 64, a
non-canonical read no longer returns after the first 64 bytes.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
Daan De Meyer (2):
      tty: n_tty: don't fail IOCB_NOWAIT writes on signals
      selftests/tty: test that io_uring doesn't sleep on a pty

Jens Axboe (4):
      tty: pass the kiocb to the line discipline read and write ops
      tty: turn the line discipline read op into a read_iter
      tty: honor IOCB_NOWAIT like O_NONBLOCK on read and write
      tty: set FMODE_NOWAIT on tty files

 drivers/bluetooth/hci_ldisc.c                   |   7 +-
 drivers/input/serio/serport.c                   |  10 +-
 drivers/net/ppp/ppp_async.c                     |   6 +-
 drivers/net/ppp/ppp_synctty.c                   |   5 +-
 drivers/tty/n_gsm.c                             |  15 +-
 drivers/tty/n_hdlc.c                            |  60 ++----
 drivers/tty/n_null.c                            |   6 +-
 drivers/tty/n_tty.c                             | 195 ++++++++++--------
 drivers/tty/pty.c                               |   1 +
 drivers/tty/tty_io.c                            | 112 ++++------
 include/linux/tty.h                             |   8 +-
 include/linux/tty_ldisc.h                       |  16 +-
 net/nfc/nci/uart.c                              |   7 +-
 tools/testing/selftests/tty/.gitignore          |   1 +
 tools/testing/selftests/tty/Makefile            |   2 +-
 tools/testing/selftests/tty/config              |   1 +
 tools/testing/selftests/tty/tty_io_uring_test.c | 258 ++++++++++++++++++++++++
 17 files changed, 466 insertions(+), 244 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-tty-bfc67b617ac0

Best regards,
--  
Jens Axboe

