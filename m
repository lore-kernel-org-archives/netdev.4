Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326882;
	b=BCynJLJ8a992Kj+Lt3nWLzml0SmBJ6fmsTktcFHfnAm6xFhTvXmY7BE6cJHoAt7597Pz
	 Tb/We3sFNPSw5AsuifQ3A+J9HbLjHxx/kKR6YeV6DhA4BVoAMH0JwKusquDLZ29TOhnkV
	 ro2j2vnk5962/YJKySGZkUv52kCy271wU4Xm0ArMZhIUdEDrv8ZOqyD8eS4RQVcN5L+oA
	 M/IEdOmsqAn/Ueh0gu1vUW5dFc4j8dxJyncZw2QlEjGRKYxFTxgqbQclHGs0P0BnqRDRi
	 rsIzmqkGhzeCaOcCXz4zeNQUKsGF7IhviQ+inBYKLNiyWhC8wloBh3WSzWEDFJI1MHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WF4c1KGP6FUnHueYr+zQxpL9K0hAsc60vj+wCac+5/w=;
	b=Omlo1ApOjoDOZ7BB4ALKCrxtjN+BjRdN3XknyR16eS7P8csujGZFxLgr3Nnkf6xNpP/b
	 fAz7hFGy2ymb2sFOfK0ncp71/5UMkyXrH3nIh9VUNQScGGp/ug5Rhw8qZZvH6oiLSQecP
	 m2czAUjhUt+KgWHSN8pus3l6cV+4waYXlK15yesJuSeJ8D2mwIY4ZsZBXL7N8QSJ/YzPL
	 XV4ob9nnsLowONz9wclJiRB7pGfMC3515W5XuCe3WCaevdOI2Bw+wway++ldAW11tcxUH
	 +aVpWKzK5ZX1lKf6YglnnuViX3Xt8rxXqMEJIF9hPxQvINQchd8Jrm53g52V51jqWSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wSeK4Z1E;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C68606A320
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 23:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C68606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wSeK4Z1E
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7085412eec.0
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 15:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326881; x=1798931681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WF4c1KGP6FUnHueYr+zQxpL9K0hAsc60vj+wCac+5/w=;
        b=wSeK4Z1EawwPfYqGn4tlSKXHN0awxNPqL+/bEqWDVW8TK9LZjlG4cKBC4GFB88D5jS
         KWbxeJJWixR/XC04qxXiT2lk3huo80i8K1WgpREjKd8P81NCZGNo2Lxx/iUiBmbWRKj9
         7wh2VdFTBy+wwSKU+GB71dKBKwmhsOMQ0VUOS9xUlq5sdJSc9yCkliXJ2LtiKw07Cb1A
         3KeztU0msfOHobFwG032sfeNTVlTM0wXjPiJIvwidnuHDgqEdVEhuHqWcBm+DPIMpq3H
         6eSFcTYSnYfXGd2L985zIeiFlkK0fs3lgSLg6D44vPnSqkGZEkFTkDdfkzsStViDiiLZ
         Yi9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326881; x=1798931681;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WF4c1KGP6FUnHueYr+zQxpL9K0hAsc60vj+wCac+5/w=;
        b=CvXvZ2rkTteRYxY6Sp2J9l1u37/8Qpm+RGHEfXTIAjrg+Q5vHxtB4adt6hYSA1zBjy
         GN7kk8qh5uAj2w9oXlP7u+LkaYsJY7xpzvoNYEf8GuTPxjRGLkh6JjyqFtWohHz7QClJ
         q2xl7nz6Egk/CotXMdZknGvqn67eQjiRdW1MHSN3U5QTFLgJu9UyfEr548grcEn2QPw6
         6XODvNQM8/2wr85hCeHAa3ONc64Af2W8EoNiJtlbK2SQ0V4zmtAXm+lkFvaQxFVJPyZH
         Wroi6XKjMULhOdFu3+gGDY4TOTAVakZewxIvHcxKraC+Ib18FnrEdLRv+Je4C5rnYRpy
         g8xA==
X-Forwarded-Encrypted: i=1; AL+hErE6pR/VkKnkwL6rpM/KbZCJh8TaiTQcONzhQ3Dx/PcIA/ikUZQEf8mvOTMeBPO1p/D63zrSOls=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiWiML1/NFtZFq9OzZbkQIrqqT6X3dyRARQbMPP5F3h8dovEgL
	9BqNioD5wLyKACqn/MkMN4dZSrBTrGtf/1oM/ndr+i1R1fNpPgGF0DFy
X-Gm-Gg: AZFdTZdu5iFOxIoE2te+uPhnpGoSltAT1UXuF9FKrk2qlvz1Ecb46tWdGpzh2I8sCW8
	UJfH91IWCtuzrCu2MaLm2PA/0ohQ8hzISjxwIPXLc2o2qEaDGBGqAiTrI3NliCuo2oGWs3fy985
	vtvr+tkZiqAJdamdCPISye/x+Ii+xKXAY9pqhQdtHS/+5wPH1CeDNbqoiqcRxIIXYgbWULZSeZQ
	ROuI4tLIGSjiT4LzHga/zLS3Maoc08BmvEa3Kt5KoNm2iQKxQgc7x3FF6OLGtkFuHpeHjHtB8RY
	aFEJwWDU1xdtuK3N3oqI7kqePrh56cybfAnzm/YJmlvmc4E4bUiWC0cfL0PCORG7vF07Ghq2DT6
	7aGdBfRVmdon7R98r5TXgUduhjKzCU+UN15CSOQ3prCjwll1nxWfBOuAcjyubMYGjD9Gcb5UHKv
	Rf8gwsUnVcfOIJFNERfGAyJXns49qtZ+2SQiqJPEMXh6S+pBr8XC0dSlbtOVoS4WJxNPdMxpU1E
	r/8DgjB6w0ADoRS5E3Hp1zbvtbav6nHpTSyQ8R7m1nTuCu5nw2ONOB8Ol+J3fQlRhuB+loDKzBP
	37E73xAXcRCEFezTr8HCSWD4yByu+kSUaYu8yOjgF+TEODLRRUT7IQzYiTVlWUTfTcF/svswVLf
	H44cT6Af3v1ZARCWadhLfroEFww8z+2yD/L2I5GyhtIvLe7MMy1P+l6OIn1A7g71XX+zHXEd5tq
	aXVA==
X-Received: by 2002:a05:7300:d0c:b0:381:1eb7:938e with SMTP id 5a478bee46e88-38b181e7711mr23967347eec.4.1798326881161;
        Sat, 26 Dec 2026 15:14:41 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm10252859eec.19.2026.12.26.15.14.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:14:40 -0800 (PST)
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
	Minghui Zhang <zhangminghui01@kylinos.cn>,
	Austin Schuh <austin.linux@gmail.com>
Subject: [PATCH net v3 00/10] sctp: fix abandoned messages, late fragments and partial delivery
Date: Sat, 26 Dec 2026 15:14:27 -0800
Message-ID: <20261226231437.304988-1-austin.linux@gmail.com>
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

This series fixes seven problems in the SCTP data path, found while working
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
 6. If the peer restarts the association during partial delivery, the
    kernel acknowledges new data but never delivers it to the
    application.  With I-DATA it does deliver it, but doesn't tell the
    application that the earlier message was cut off.
 7. A FORWARD TSN about an earlier message, retransmitted ones included,
    aborts a live partial delivery, losing a reliable message and
    stalling its stream.

Patches 8-10 add the selftests.  8 and 9 add cases to sctp_ifwdtsn.sh for
1 and 2.  10 adds sctp_inject, a scripted peer that sends exact chunk
sequences over AF_PACKET, for 3-7: the orders that trigger them only
come up by chance with a real sender over a lossy link.  Each fix names
the cases that fail without it.

The fixes are independent, except that 7 needs 5 and 6: a partial
delivery that 7 no longer aborts could have started with a gap below
it, or have been left behind by a restart, and then not continue.  They
should be backported together.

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
   messages in 7), only the cases for that part fail;
 - the RTT cases also pass with HZ=250;
 - sctp_ifwdtsn.sh, sctp_inject.sh and sctp_vrf.sh pass;
 - lksctp-tools func_tests pass, v4 and v6;
 - the bridge's own SCTP tests pass; two of them fail on net/main and
   pass from 1 on;
 - no KASAN or kmemleak reports, and one from lockdep that net/main
   gives too: sctp_bind_addr_state() walks an RCU list outside a reader
   section when an ABORT is processed from the socket backlog.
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
sashiko review locally, as on v1 and v2, and fixed what it found, except
for a few Low findings.  I reviewed every line before posting.  1 was
found by a unit test of the bridge, and 2 by running the bridge on an
ARM64 board.  3 was reported by Tim Budding while he was fixing
I-FORWARD-TSN; thanks, Tim:
https://lore.kernel.org/all/20261026052706.187296-1-tim.budding@gmail.com/
4, 5 and 7 were found by a stress test program the agent wrote to
exercise partial delivery, which the bridge doesn't reach as configured
today, and 6 by sashiko's review of v2.
Each commit message says how its bug was found.

Changes in v3, mostly from sashiko's review of v2:
 - 6 is new: end partial delivery when the association restarts.  7
   (6 in v2) removed the FORWARD TSN that used to end it; new
   restart_ends_pd and restart_ends_pd_idata cases.
 - 3: the skip kept for a stream is the highest one, not the last; say
   so in the comment and the commit message.
 - 10: fix the comment and description of fwdtsn_names_ordered_pd, whose
   FORWARD TSN reaches the first fragment handed over.  net/main has
   CONFIG_PACKET in the selftest config now, so don't add it.
 - add Minghui Zhang's Tested-by for v2 (thanks), except to 6, which is
   new, and 10, which has new cases.
 - rebased on net/main.
v2: https://lore.kernel.org/all/20261221001551.3139473-1-austin.linux@gmail.com/

Changes in v2 (v2 numbering), mostly from sashiko's review of v1 (thanks):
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

Austin Schuh (10):
  sctp: send a FORWARD TSN for the unsent rest of an abandoned message
  sctp: restart RTT measurement when the timed chunk is abandoned
  sctp: drop late fragments of skipped messages
  sctp: deliver the lobby first when partial delivery ends
  sctp: only start partial delivery when the message can finish
  sctp: end partial delivery when the association restarts
  sctp: only abort the partial delivery a FORWARD TSN skips
  selftests: net: sctp: test an expired message that was only partly
    sent
  selftests: net: sctp: test RTT measurement after the timed chunk is
    abandoned
  selftests: net: sctp: feed the receiver exact chunk sequences

 include/net/sctp/stream_interleave.h        |   1 +
 include/net/sctp/structs.h                  |   5 +
 include/net/sctp/ulpqueue.h                 |  10 +-
 net/sctp/associola.c                        |  15 +-
 net/sctp/chunk.c                            |   3 +-
 net/sctp/outqueue.c                         |  75 +-
 net/sctp/sm_statefuns.c                     |   6 +
 net/sctp/stream.c                           |  17 +-
 net/sctp/stream_interleave.c                |  80 +-
 net/sctp/ulpqueue.c                         | 149 +++-
 tools/testing/selftests/net/.gitignore      |   1 +
 tools/testing/selftests/net/Makefile        |   2 +
 tools/testing/selftests/net/sctp_ifwdtsn.c  | 595 +++++++++++++-
 tools/testing/selftests/net/sctp_ifwdtsn.sh | 161 +++-
 tools/testing/selftests/net/sctp_inject.c   | 859 ++++++++++++++++++++
 tools/testing/selftests/net/sctp_inject.sh  | 268 ++++++
 16 files changed, 2155 insertions(+), 92 deletions(-)
 create mode 100644 tools/testing/selftests/net/sctp_inject.c
 create mode 100755 tools/testing/selftests/net/sctp_inject.sh


base-commit: 76c16ec1e8dfdb7b0013d87ab97ec614e5f0e454
-- 
2.47.3

