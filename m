Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120334;
	b=I1giY/0rKUkDJOOdeM3C784UfKb46VhEMOxruqcuDnRNNk/lsZpmQnQwkakucMm62izE
	 cRUUnJ3JQAS5FSLXIpR2qCCYEJX76qRcU4WKlHRoTiyVYb3eywyDwStd0nkyzdQeu8piY
	 Y3ODVsG+aHI/Tx6vzaqLcmPzmAszr8Hws4F0MFy6LnhgS0R31RLUo7c+nFttJGOLNOoCq
	 kKSA/X543Xh+8gWUqb+C1UaN4wlJMJblwcqXDDRKWlZyqvYgkB4+HGoiR3VCD8IRkwA5J
	 rCOm3wnhyORxnvEzoNMAjleRJeb5KO87anwFTkunITFiHJuVmXoG4McrsYyB83PZBuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GFKt1kxVALXFpBIxTcmT57ZdmEkMh7g7SI96USyRe5E=;
	b=LH7HJG51xPEYHduCWAt7a6LC1E2hSaCI4oxFwrMeQRUPEABNJ+wdGe8fJTcGB8wIKmYZ
	 XHOjoJNCwCHfgtHU1KHSkbky+KuRLpoWWshF7yfjnvauO3mmwJl2lJ3V1J2Py7oDFYbJa
	 FA/L0kPksGk5MM5m2AMTAPkdlevz2AwT2lqUyWl1mVt6dLCO/gHyBd+vH+bD9N943v0Jb
	 EQJsi55J9352HD4W2wZkTeNT33MDXTLFB4KMGLGA06i+ocGB17jnQEVERqrl5kitTQEmL
	 7SJqz5ZBbox1Nyh19GNMaOVdL66ChsvNvIcX7aePEM0J+mwJHRXxADfEhGtuqmzy5Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oZ/aebhq";
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC8EC606A325
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 00:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC8EC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZ/aebhq
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921e7e4b493so30416736d6.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 16:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120333; x=1797725133; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GFKt1kxVALXFpBIxTcmT57ZdmEkMh7g7SI96USyRe5E=;
        b=oZ/aebhqQ4hLOrQj13n5612zTqpV2EWV4fJJLojb+JbeYz8ykXWKaJF32ehYTHsjnf
         /n/oxAx+yUQikWLPznG+0ESpzprq5XTY4T6RLnr5ADE5NNioKw4mCn2fEU9AcbNj8AXh
         ZFoogadruQY+6cpggnb+gqXku7bADImzbSZQ2UR1WSQR7JGt2HVhTJyfGvxh4mupXjHK
         Y+/Lqe5SaHIyGbjf0VOhrxL09x9ZbPF3nfn1tjD6cWhhP149ARatoQSGnTEDaApygx3I
         IOSFdDI+QV3MKAAsuEJ0BEO1CwxDyGJx3NObOqhO7bO0z7YOQvpppmuPHnYXpkW6O2bK
         RyHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120333; x=1797725133;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GFKt1kxVALXFpBIxTcmT57ZdmEkMh7g7SI96USyRe5E=;
        b=JVt/l0MyCCxSGkOv3PmiEnLFkoLcH/KR9kDjFPmozHT2OkFm0ItuMwLT5jCp8/vl+M
         8ZY25TmorUkCpcFe9VVTCWA123dAvjVEkE++359wk2iY14qflIYNbRQ2SCPEXN3FIxbf
         6iqJlsZ5gWdKwk2HfkR4CiuijVTlHkVV8apJSXwSK0qjbS2mmfceNPnUEsoOTotgHVI8
         ePVT8Jt+9nWV6oZS+jQp3VfBw2iJMjqHibrvUoBcfdN6tfEHmnAMuZ4HAQ+JbtfsmYSs
         H6xrM8KRtqhmiPg059RF5MM2rtN5rXPt5CjKXUEIgbdk6SKNmTgXxkzQWd6PNt/7t4AA
         iipA==
X-Gm-Message-State: APuU4Z9QkzUzVF2Mz0Nw8tb3196cLJswYKcBv/tLjJ7Dct2h6LDYTz0o
	FWeSBp9I5um4qFA991hYXxNCEaXLZEGVeB6q76SLgMZ839hElLn8HuCYnFhYZour
X-Gm-Gg: AZFdTZdf3oGp0meB9It7LG44M8FAl6B5PDHP2F7UrjjWGBS/2LRBfa5asPpckxDDu3L
	2922I5feENaXCo95yN/Gwfuu+/UYagjz93QXsqygR28vScxjiVStqIXorVCHL33vxpwdDDET8qq
	E6Q9ipd4/5jUUKbWSB/VWaJ+mP4w3LlU95TOZ4Sx0wvDLNrpdKY/zA9cXSgsX4kLQA2KRvWzc1M
	K5VSw+1fme10VBTl1HpkW+mMhnbNxQGSFasUj81LTVmgv8gOQm613xKbSfdsa+8rJtSJvXuOQZ3
	hNVr9PgijfHX0bmBBAEhyHveOprURXAKH+NKT1ZdcsEuMRxx8qbsIJq7eHilsWfSiKrWPOQX2am
	FI+rpxzR3M25lw+TyW3G78IZ2XTRBquDGD/Mc7BY1qoFDOvvfoMhgjuOMPQVz19gSDP/mDERH5h
	HNJ2F1jmv1l7FoN/A7DTT5bYsJsb0wLb6lquiWs7+zSRnCSKsCAtfjpXuayQVTbEiJ0ina4txUG
	mbP/V3sF6OLAHx6LP9YEeqx0B1ZZ/rBEp76WbxKz9qr4/CEwOA/mjoDUOvuCaFo8TVfJswS9gZ9
	lH1DXJCKOUjtq5G7v1TzoRNrjIrbI5ECiEXCRDjBBSiIX5N6Ew8u7/tl9t4F1AGOnZjq/b5Jghe
	V9FR2zJ8cqeGXo+wnIox96yuGXBRhKQsBe2UsoVg7zGE7T0c/uNAoIuNdyKeyHvANNILgPIA=
X-Received: by 2002:a05:620a:44d4:b0:947:1d0a:c8b5 with SMTP id af79cd13be357-94b0037edc8mr414627885a.54.1797120332491;
        Sat, 12 Dec 2026 16:05:32 -0800 (PST)
Received: from wsfd-netdev58.anl.eng.rdu2.dc.redhat.com ([66.187.232.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm19211685a.23.2026.12.12.16.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:05:31 -0800 (PST)
From: Xin Long <lucien.xin@gmail.com>
To: network dev <netdev@vger.kernel.org>,
	quic@lists.linux.dev
Cc: davem@davemloft.net,
	kuba@kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Stefan Metzmacher <metze@samba.org>,
	Moritz Buhl <mbuhl@openbsd.org>,
	Tyler Fanelli <tfanelli@redhat.com>,
	Pengtao He <hepengtao@xiaomi.com>,
	Thomas Dreibholz <dreibh@simula.no>,
	Jamie Bainbridge <jamie.bainbridge@gmail.com>,
	=?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	Yaroslav Syrytsia <me@ys.lc>,
	Shardul Bankar <shardul.b@mpiricsoftware.com>,
	Hiroshi Ioka <hirochachacha@gmail.com>,
	Cristian Calin <cristian.calin@simplekube.ro>,
	Marc Blanchet <marc.blanchet@viagenie.ca>,
	Geliang Tang <geliang@kernel.org>,
	linux-cifs@vger.kernel.org,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Tom Talpey <tom@talpey.com>,
	Henrique Carvalho <henrique.carvalho@suse.com>,
	kernel-tls-handshake@lists.linux.dev,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Steve Dickson <steved@redhat.com>,
	Hannes Reinecke <hare@suse.de>,
	Alexander Aring <aahringo@redhat.com>,
	David Howells <dhowells@redhat.com>,
	Matthieu Baerts <matttbe@kernel.org>,
	John Ericson <mail@johnericson.me>,
	Cong Wang <xiyou.wangcong@gmail.com>,
	"D . Wythe" <alibuda@linux.alibaba.com>,
	Jason Baron <jbaron@akamai.com>,
	illiliti <illiliti@protonmail.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Daniel Stenberg <daniel@haxx.se>,
	Andy Gospodarek <andrew.gospodarek@broadcom.com>,
	mef@scarletmail.rutgers.edu,
	paul@jakma.org,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Hangbin Liu <hangbin.liu@linux.dev>
Subject: [PATCH net-next 00/15] net: implement QUIC data path, socket APIs, and documentation
Date: Sat, 12 Dec 2026 19:03:45 -0500
Message-ID: <cover.1797120240.git.lucien.xin@gmail.com>
X-Mailer: git-send-email 2.47.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a detailed introduction, architecture, interface, use cases, and test
coverage information, please refer to the cover letter of patchset [1].

Patches
=======

Note: This implementation is organized into five parts and submitted across
two patchsets for review. This patchset includes Parts 3–5, while Parts 1–2
were submitted in the patchset [1].

Due to the large size of patchset, selftests in Part 5 will be submitted
separately in a dedicated patchset.

1. Infrastructure (2):

  net: define IPPROTO_QUIC and SOL_QUIC constants
  net: build socket infrastructure for QUIC protocol

2. Subcomponents (13):

  quic: provide common utilities and data structures
  quic: provide family ops for address and protocol
  quic: provide quic.h header files for kernel and userspace
  quic: add stream management
  quic: add connection id management
  quic: add path management
  quic: add congestion control
  quic: add packet number space
  quic: add crypto key derivation and installation
  quic: add crypto packet encryption and decryption
  quic: add timer management
  quic: add packet builder base
  quic: add packet parser base

3. Data Processing (8):

  quic: add frame encoder and decoder base
  quic: implement outqueue transmission and flow control
  quic: implement outqueue sack and retransmission
  quic: implement inqueue receiving and flow control
  quic: implement frame creation functions
  quic: implement frame processing functions
  quic: implement packet creation functions
  quic: implement packet processing functions

4. Socket APIs (6):

  quic: support bind/listen/connect/accept/close()
  quic: support sendmsg() and recvmsg()
  quic: support socket options related to interaction after handshake
  quic: support socket options related to settings prior to handshake
  quic: support socket options related to setup during handshake
  quic: support socket ioctls and socket dump via procfs

5. Documentation and Selftests (3):

  Documentation: describe QUIC protocol interface in quic.rst
  quic: create sample test using handshake APIs for kernel consumers
  selftests: net: add tests for QUIC protocol

References
==========

[1] https://lore.kernel.org/netdev/cover.1795393690.git.lucien.xin@gmail.com/

Xin Long (15):
  quic: add frame encoder and decoder base
  quic: implement outqueue transmission and flow control
  quic: implement outqueue sack and retransmission
  quic: implement inqueue receiving and flow control
  quic: implement frame creation functions
  quic: implement frame processing functions
  quic: implement packet creation functions
  quic: implement packet processing functions
  quic: support bind/listen/connect/accept/close()
  quic: support sendmsg() and recvmsg()
  quic: support socket options related to interaction after handshake
  quic: support socket options related to settings prior to handshake
  quic: support socket options related to setup during handshake
  quic: support socket ioctls and socket dump via procfs
  Documentation: describe QUIC protocol interface in quic.rst

 Documentation/networking/index.rst |    1 +
 Documentation/networking/quic.rst  |  194 ++
 MAINTAINERS                        |    1 +
 net/quic/Makefile                  |    3 +-
 net/quic/connid.c                  |   64 +-
 net/quic/crypto.c                  |   18 +-
 net/quic/crypto.h                  |   13 +-
 net/quic/family.c                  |  316 ++-
 net/quic/family.h                  |   10 +
 net/quic/frame.c                   | 3578 ++++++++++++++++++++++++++++
 net/quic/frame.h                   |  231 ++
 net/quic/inqueue.c                 |  744 ++++++
 net/quic/inqueue.h                 |   66 +
 net/quic/outqueue.c                | 1640 +++++++++++++
 net/quic/outqueue.h                |  129 +
 net/quic/packet.c                  | 2149 ++++++++++++++++-
 net/quic/packet.h                  |   21 +-
 net/quic/path.c                    |   13 +
 net/quic/path.h                    |    4 +
 net/quic/pnspace.h                 |    6 +
 net/quic/protocol.c                |  377 ++-
 net/quic/protocol.h                |    2 +
 net/quic/socket.c                  | 2641 +++++++++++++++++++-
 net/quic/socket.h                  |   30 +-
 net/quic/stream.c                  |   46 +-
 net/quic/stream.h                  |    7 +-
 net/quic/timer.c                   |   74 +
 27 files changed, 12143 insertions(+), 235 deletions(-)
 create mode 100644 Documentation/networking/quic.rst
 create mode 100644 net/quic/frame.c
 create mode 100644 net/quic/frame.h
 create mode 100644 net/quic/inqueue.c
 create mode 100644 net/quic/inqueue.h
 create mode 100644 net/quic/outqueue.c
 create mode 100644 net/quic/outqueue.h

-- 
2.47.1

