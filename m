Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812156;
	b=ysltok3nzbbE+WUbp7FxQ0S3hoPsB0ff6IVUlHNoo4v1WT2q+VZZ81b30fRPpWhAZ05e
	 b+082UfQ29B35oiub4s0D1vrAIFpYJmMW2TqH44+nU1ozMiV3f+7CRb+qRmCf7QkuKIkd
	 OSOKFotubOlT9yUzqgGjasq3pM9TCYfNhdVO5J1zHSPdF2pICfE/9SG6sxh3G2kla9O6e
	 MuHBHB2r9vFfQq5SxpCo8mdwvrnxilivkiZnr+CzEr6D7IEeUQG3CbYjngNg86aOsYk0M
	 F+re14N9+737gOxdhEChQBUCj4WDkXATwEjTP1xH9eu6EXExbYwXi/8L0S2C5dZj9tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b0XJoZu+mxo82sijkfhy8rY16lmHzrSVRyU1B7LBMVg=;
	b=iQMqY5Z0dfI4RCY2WZNRw+S3aX9QDeLdc37N2ezFvGfzSnEIAPozLXon3ARIfDZmj7S8
	 xp2Tn1ah1ytCH0NndJyUGAFABApzV0rq+00Tx2DVo2hyGZHorqN+OeyFN9Z6NSwNNGwje
	 mqP4JNDJCP5DDc4NIARrY4fjipLSWv4v05JPQyA6APis6neuBgavCfs91rE9UJKMUASPA
	 Uctttyx0gp9eiBlZ+OKxLTqf0IgYRIPpUe4VJq+pK41LanIMvl0ExMN/WR85c/ZO4AxID
	 vJ7zL+lbB6F49TkgBWQev9WJhlXatHZZuV751YrqWpBcWmb7ktMzFElF+nSiU1w6mrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SGpudBtQ;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29F5606A332
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 00:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B29F5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SGpudBtQ
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2761c69fbso8389141c88.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 16:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797812155; x=1798416955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b0XJoZu+mxo82sijkfhy8rY16lmHzrSVRyU1B7LBMVg=;
        b=SGpudBtQSGeQ/2aMXEpbPQYdO6x1wyRs084KIQ25F/2TXudAJkrk4nA+22HLdkNpxP
         vaJTiHfK53P/rD9NQyKM4BydBv8SOWc/iXAeXOR3HzjPwORTAoBgYEkJimswia5orJXw
         5R4yWDblNgd+4WsV75KCx89XshJtKyBkVpalOVko9QTkwMPTiYYhuFIu7eTQPPkEdSQ4
         PH4mDdOrsgls5DsTJyLhTa6EH3er+fIcvUooeN2w7Ke3LknJmiND36olQhMgCqz68t0T
         4hd5du/6fzxmbUR3XO573DT99tpszCakVBdnIkrKSB08YtgeZHF3X1/agGMNTPbITaAU
         z5pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797812155; x=1798416955;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b0XJoZu+mxo82sijkfhy8rY16lmHzrSVRyU1B7LBMVg=;
        b=vg9HZ+ToLw8XnrNsq6YLNUiqu/7eyXbF3FIctJbgNHJuISIRUXF0nGKdUn4FduDk30
         0j22L5es7rIBmgBRWXNpdmWoXx1pQPaVBVD7qM95qFpvzWlh1cSxxrH5FjNhQyYAWSRS
         5o3sWZnFmzCHKKLwL1cXA9GS/gV/aqcklezOswht8foab4JO/OzDMSCI0l+l/4WFwpEw
         G5dhNhPNwoW5lOI8QkH+7MXj37RZ1K6hVx4DHuvgl5On6TcVvd3r7GrthHZdbQpQwi9G
         lU5xlz0flLUp0j6FbpAzxQztxDYSqg345da4pPvLmrKrmtl8FBlBYIOSUh79I813MkC3
         EXUw==
X-Forwarded-Encrypted: i=1; AL+hErH8ya5s+t8FX6yoE80Yar2OJNapyxTz5nyMXwjIDm+q0qD3bsErq+D0ErjtxT05IybilQM26iA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGT0RbdAtt+p01XOvcw7a9qNY5vplS7Pv7WDG2KeIGV1Umoyp3f
	LzN8Nr+X+DdlCzTR4xMEQEZbdcP5C93aw8M5Mifqsh+g0G561ZuvjMgs
X-Gm-Gg: AZFdTZeAaP+3DAauopp+5toiMhIDbPEPy86YmrMyOg41xH5Iym7VoR3ST4f0M/CBugR
	G3LD3ny23OEpfA3ZBtWTp/PGKGBKd0KHo4in/b8aJfcNJPEmWv9ZWPIlKjO3FJok35G2TY2/uyv
	+I0LdwPv39C3VI+U5JraK2+/t9JmMBdYz6++MQNyB/Vq1YU1PxEyob77aTEe/344rlfmLdZG/kF
	+fyn/UF6MgKen7Whf94TZuqMOzMmWbAVx3/oi0p2m5jtGx+0KYZFqWns8s4YptdIqQh9HmYB+/R
	pZS8+YB6f86SZBDosgYulLIE8GMI3mzlGZKwl0ljUC6hH9f9tQRaJHn1xaUiUAnUT7pbKazjbec
	65/aDgD8d4vyWuPmhiKaX9paU4pm+neeDHjbG77DX55MpS5Rj2dXj3PBtpGiSAmp6ni37i7Yqt+
	EJtWyZfmFFHqDPS2KnIsezvjehe8NJN15Rw/gemtgPaUcroPCR5QCopQboXx6J8rPBrMXL0GHCA
	G6rs70raeI1vvSg9Y9pGvkl6mh8luPnZPcNe+7ffhxk2qHvcxt+Si9maem/ihUrmi2hIGmXO170
	/QAZthvQ4h3Yl3sxLD4dJcgAruQZEYzE+3KenzImZe81Lp9qe0GwZN7ebAx8Q0qOoS1FIqiirHy
	M7Z7/NfYqNGVgxyCg+9HXfGybHQn4uUareo2vd7lyHPUTkqYHCTjpzVfc0e26UMIHSfllloE5y7
	pZFwJE0GIHg16eDZjY0UJS10c=
X-Received: by 2002:a05:701a:694a:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1c1498d5903mr5516559c88.1.1797812154598;
        Sun, 20 Dec 2026 16:15:54 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm19239306c88.7.2026.12.20.16.15.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:15:54 -0800 (PST)
From: Austin Schuh <austin.linux@gmail.com>
To: Xin Long <lucien.xin@gmail.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Austin Schuh <austin.linux@gmail.com>
Subject: [PATCH net v2 0/9] sctp: fix abandoned messages, late fragments and partial delivery
Date: Sun, 20 Dec 2026 16:15:42 -0800
Message-ID: <20261221001551.3139473-1-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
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

This series fixes six problems in the SCTP data path, found while working
on our userspace SCTP message bridge application, which uses PR-SCTP,
and adds selftests that reproduce each of them on an unmodified kernel.

Sender, PR-SCTP:

 1. A message abandoned after part of it was sent and acked, because its
    lifetime ran out or a message of higher priority pruned it, is never
    skipped: the unsent rest is freed without TSNs and no FORWARD TSN is
    sent, so the receiver waits for it forever and the stream, then the
    association, stalls.
 2. If the chunk a transport is timing for RTT is abandoned, RTT
    measurement stops for good on that transport, and the RTO stays where
    it was, backed off or not.

Receiver:

 3. A fragment of a skipped message can arrive after the FORWARD TSN.
    For an ordered message, the receiver then aborts the association.
    For an unordered I-DATA message, the fragment is merged into the
    next message.  With DATA, fragments that arrived before it are not
    freed either.
 4. With fragment interleave on, messages that waited in the lobby during
    partial delivery are overtaken by the ones the reassembly queue
    releases when it ends.
 5. With SCTP_PARTIAL_DELIVERY_POINT set, partial delivery starts with a
    gap below the message: an ordered message is handed over ahead of
    the one before it, or the stream stalls.
 6. A FORWARD TSN about an earlier message, retransmitted ones included,
    aborts a live partial delivery, losing a reliable message and
    stalling its stream.

Patches 7-9 add the selftests.  7 and 8 add cases to sctp_ifwdtsn.sh for
1 and 2.  9 adds sctp_inject, a scripted peer that sends exact chunk
sequences over AF_PACKET, for 3-6: the orders that trigger them only
come up by chance with a real sender over a lossy link.  Each fix names
the cases that fail without it.

The fixes are independent, except that 6 needs 5: a partial delivery
that 6 no longer aborts could have started with a gap below it, and then
not continue.  They should be backported together.

Testing: on net/main (base below) in a virtme-ng VM with KASAN, lockdep
and kmemleak:
 - each commit built and run on its own against the final selftests:
   every case for a fix fails until that fix and passes from then on,
   apart from a few that check what net/main already gets right, and
   on the tip the sctp_ifwdtsn cases for 1 and 2 pass 10 runs out of 10
   and the sctp_inject ones 5 out of 5;
 - with any one part of a fix taken out (each of the four places 1
   skips the unsent rest from, its SEND_FAILED change and its PRIO
   accounting, each of the three RTT measurement clears in 2, the
   reassembly queue flush, the unordered skip expiry, keeping the
   newest unordered skip and forgetting the skips on a reset in 3, each
   of the three partial delivery checks and the lobby for whole
   messages in 6), only the cases for that part fail;
 - the RTT cases also pass with HZ=250;
 - sctp_ifwdtsn.sh, sctp_inject.sh and sctp_vrf.sh pass;
 - lksctp-tools func_tests pass, v4 and v6;
 - the bridge's own SCTP tests pass; two of them fail on net/main and
   pass from 1 on;
 - no KASAN, lockdep or kmemleak reports.
Patches 1 and 3 were also reproduced with the bridge itself between two
ARM64 boards, on a 6.12 vendor kernel, and fixed there by backports of
earlier versions of them.  Earlier versions of the patches, on 6.12 and
6.18, have also run in stress tests (large messages, PR-SCTP lifetimes,
loss, reordering and duplication from netem) and soaks on two ARM64
boards.
The series adds no warnings to net/sctp with W=1 under gcc, clang and
i386 allmodconfig, or with sparse.

The fixes, selftests and commit messages were written by an LLM coding
agent (Claude) working with me on the message bridge, and several were
also checked by a second review agent.  I also ran several rounds of
sashiko review on v2 locally, as on v1, and fixed what it found, except
for a few Low findings.  I reviewed every line before posting.  1 was
found by a unit test of the bridge, and 2 by running the bridge on an
ARM64 board.  3 was reported by Tim Budding while he was fixing
I-FORWARD-TSN; thanks, Tim:
https://lore.kernel.org/all/20261026052706.187296-1-tim.budding@gmail.com/
4-6 were found by a stress test program the agent wrote to exercise
partial delivery, which the bridge doesn't reach as configured today.
Each commit message says how its bug was found.

Changes in v2, mostly from sashiko's review of v1 (thanks):
 - 1: give the unsent rest of the message one TSN instead of one per
   fragment, which could push the next message past the peer's TSN map,
   and drop the TSN map limit that is no longer needed.  Also do it
   when sent fragments are pruned for a message of higher priority or
   abandoned on retransmission, which could hang the same way, keeping
   the PRIO pruning accounting and the SCTP_SEND_FAILED events; new
   unsent_tail_prio, unsent_tail_t3 and unsent_tail_rtxq cases.
 - 3: with DATA, also free fragments of the skipped message that arrived
   before the FORWARD TSN, in one pass over the reassembly queue per
   FORWARD TSN; new early_ordered_data case.  Say that unordered DATA
   isn't covered.  New unordered_skip_highest and reset_skip cases for
   which skip is remembered.
 - 4: report the messages sctp_clear_pd() moves out of the lobby, so
   the reader is woken for them; put the stray comment back.
 - 6 (5 in v1, now after 5, which it needs): compare the FORWARD TSN
   with the first fragment of the message in partial delivery, not the
   last one handed over, which missed a FORWARD TSN that stopped in
   between.  While partial delivery goes on, send a whole reassembled
   message that the FORWARD TSN releases from the ordering lobby to the
   partial delivery lobby, instead of appending it to the message in
   partial delivery.  New fwdtsn_reaches_pd_start, fwdtsn_names_pd_only
   and pd_lobby_reaped cases.
 - 7, 8: the SEND_FAILED check compares with the number of fragments
   sent, and the unsent_tail_prio cases check the PRIO statistics; fix
   comments and headers.  7 also gets the new cases for 1 and 3.
 - 9: end the association with an ABORT, so a passing case doesn't
   leave it and its namespace for minutes; check that the receiver holds
   no data at the end, and that I-DATA partial delivery aborts name
   stream 1; make the late unordered fragments ones a sender could send,
   after another message; new unordered_skip_remembered case.
 - rebased on net/main.
v1: https://lore.kernel.org/all/20261213211121.1036527-1-austin.linux@gmail.com/

Austin Schuh (9):
  sctp: send a FORWARD TSN for the unsent rest of an abandoned message
  sctp: restart RTT measurement when the timed chunk is abandoned
  sctp: drop late fragments of skipped messages
  sctp: deliver the lobby first when partial delivery ends
  sctp: only start partial delivery when the message can finish
  sctp: only abort the partial delivery a FORWARD TSN skips
  selftests: net: sctp: test an expired message that was only partly
    sent
  selftests: net: sctp: test RTT measurement after the timed chunk is
    abandoned
  selftests: net: sctp: feed the receiver exact chunk sequences

 include/net/sctp/stream_interleave.h        |   1 +
 include/net/sctp/structs.h                  |   5 +
 include/net/sctp/ulpqueue.h                 |  10 +-
 net/sctp/chunk.c                            |   3 +-
 net/sctp/outqueue.c                         |  75 +-
 net/sctp/sm_statefuns.c                     |   6 +
 net/sctp/stream.c                           |  17 +-
 net/sctp/stream_interleave.c                |  80 +-
 net/sctp/ulpqueue.c                         | 149 +++-
 tools/testing/selftests/net/.gitignore      |   1 +
 tools/testing/selftests/net/Makefile        |   2 +
 tools/testing/selftests/net/config          |   1 +
 tools/testing/selftests/net/sctp_ifwdtsn.c  | 595 ++++++++++++--
 tools/testing/selftests/net/sctp_ifwdtsn.sh | 161 +++-
 tools/testing/selftests/net/sctp_inject.c   | 834 ++++++++++++++++++++
 tools/testing/selftests/net/sctp_inject.sh  | 253 ++++++
 16 files changed, 2106 insertions(+), 87 deletions(-)
 create mode 100644 tools/testing/selftests/net/sctp_inject.c
 create mode 100755 tools/testing/selftests/net/sctp_inject.sh


base-commit: f9586e5537ad77b981cc3d4647fe3de68c49c69c
-- 
2.47.3

